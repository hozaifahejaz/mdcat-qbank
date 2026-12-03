import SwiftUI

/// Where the student is in the app, and the account and settings every screen reads.
@MainActor
@Observable
final class AppModel {
    enum Stage: Equatable {
        case splash
        case signedOut
        case gate
        case deviceLimit
        case locked(String?)
        case update
        case main
    }

    var stage: Stage = .splash
    var user: User?
    var config: AppConfig?
    var auth: AuthConfig?
    var banks: [Bank] = []
    var startError: String?
    var gateError: String?
    var limitDevices: [Device] = []
    /// A test to open over the tabs (set by Home, Practice, Mocks and Mistakes).
    var openTest: String?
    /// The review to open over the tabs after a test is submitted.
    var openReview: String?

    let api = API.shared

    init() {
        api.onEvent = { [weak self] e in
            guard let self else { return }
            switch e {
            case .signedOut: self.user = nil; self.openTest = nil; self.stage = .signedOut
            case .locked: if self.stage == .main { self.stage = .locked(nil) }
            case .updateRequired: self.stage = .update
            }
        }
    }

    /// Start-up: settings, then the stored session, then the device gate.
    func start() async {
        startError = nil
        do {
            let cfg = try await api.appConfig()
            config = cfg
            if (cfg.minVersion ?? 1) > api.version { stage = .update; return }
            auth = try? await api.authConfig()
            GoogleAuth.configure(webClientId: cfg.google?.webClientId)
        } catch let e as APIError {
            startError = e.message
            return
        } catch { startError = APIError.offline.message; return }
        guard Keychain.token != nil else { stage = .signedOut; return }
        await afterSignIn()
    }

    /// After any sign-in: load the account, then claim this phone.
    func afterSignIn() async {
        do {
            guard let u = try await api.me() else { stage = .signedOut; return }
            user = u
            stage = .gate
            await gate()
        } catch let e as APIError {
            if e.isOffline { startError = e.message; stage = .splash } else { stage = .signedOut }
        } catch { stage = .signedOut }
    }

    /// Claims this phone as the account's active device. Two devices may be registered; only one is active at a time.
    func gate() async {
        gateError = nil
        do {
            let r = try await api.claim()
            switch r.status {
            case "device_limit": limitDevices = r.devices ?? []; stage = .deviceLimit
            case "takeover_limit": gateError = "You've switched devices too often today. Try again later."; stage = .gate
            default:
                if banks.isEmpty { banks = (try? await api.banks()) ?? [] }
                stage = .main
            }
        } catch let e as APIError {
            gateError = e.message
            stage = .gate
        } catch { gateError = APIError.offline.message }
    }

    /// Coming back to the front: still the active device? Idle claims again without asking.
    func checkIn() async {
        guard stage == .main else { return }
        guard let r = try? await api.check() else { return }
        switch r.status {
        case "locked": stage = .locked(r.active_label)
        case "active": break
        default: _ = try? await api.claim()
        }
    }

    func refreshUser() async { if let u = try? await api.me() { user = u } }

    func signOut() async {
        await api.signOut()
        GoogleAuth.signOut()
        user = nil
        openTest = nil
        stage = .signedOut
    }
}
