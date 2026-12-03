import AuthenticationServices
import GoogleSignIn
import UIKit

/// Google sign-in: Google's own sheet, then the server checks the ID token. The token is made out to the website's
/// client ID (serverClientID), so the server checks it the same way as the Android app's.
enum GoogleAuth {
    private static var iosClientId: String? {
        let id = Bundle.main.object(forInfoDictionaryKey: "GIDClientID") as? String ?? ""
        return id.hasSuffix(".apps.googleusercontent.com") ? id : nil
    }

    private(set) static var available = false

    static func configure(webClientId: String?) {
        guard let iosClientId, let webClientId, !webClientId.isEmpty else { available = false; return }
        GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: iosClientId, serverClientID: webClientId)
        available = true
    }

    /// The ID token, or nil when the student closed the sheet.
    @MainActor
    static func idToken() async throws -> String? {
        guard let root = UIApplication.shared.connectedScenes.compactMap({ ($0 as? UIWindowScene)?.keyWindow?.rootViewController }).first else { return nil }
        var top = root
        while let p = top.presentedViewController { top = p }
        do {
            let r = try await GIDSignIn.sharedInstance.signIn(withPresenting: top)
            return r.user.idToken?.tokenString
        } catch GIDSignInError.canceled {
            return nil
        }
    }

    static func handle(_ url: URL) -> Bool { GIDSignIn.sharedInstance.handle(url) }
    static func signOut() { GIDSignIn.sharedInstance.signOut() }
}

/// What Sign in with Apple hands back: the identity token, and the name (Apple gives it only the first time).
struct AppleCredential {
    let idToken: String
    let name: String?

    init?(_ auth: ASAuthorization) {
        guard let c = auth.credential as? ASAuthorizationAppleIDCredential, let data = c.identityToken, let token = String(data: data, encoding: .utf8) else { return nil }
        idToken = token
        let parts = [c.fullName?.givenName, c.fullName?.familyName].compactMap { $0 }.filter { !$0.isEmpty }
        name = parts.isEmpty ? nil : parts.joined(separator: " ")
    }
}
