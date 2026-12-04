import SwiftUI

/// A centred message page with the markhor, used by the device screens.
struct MessagePage<Actions: View>: View {
    let title: String
    let text: String
    @ViewBuilder var actions: Actions
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Spacer()
            Image("Logo").resizable().scaledToFit().frame(height: 48).foregroundStyle(Theme.blue)
            Text(title).font(Fonts.title).foregroundStyle(Theme.ink)
            Text(text).font(Fonts.body).foregroundStyle(Theme.muted)
            Spacer()
            VStack(spacing: 12) { actions }
        }
        .padding(24).frame(maxWidth: 480)
    }
}

/// Claiming this phone: a spinner while it goes, or what went wrong.
struct GateView: View {
    @Environment(AppModel.self) private var model
    var body: some View {
        if let e = model.gateError {
            MessagePage(title: "Can't open your account here yet", text: e) {
                MainButton("Try again") { Task { await model.gate() } }
                MainButton("Sign out", filled: false) { Task { await model.signOut() } }
            }
        } else {
            Loading().task { await model.gate() }
        }
    }
}

/// Two devices are registered already: remove one to use this phone.
struct DeviceLimitView: View {
    @Environment(AppModel.self) private var model
    @State private var busy: String?
    @State private var note: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Spacer()
            Text("You're signed in on two devices").font(Fonts.title).foregroundStyle(Theme.ink)
            Text("Remove one to use Markhor Prep on this \(UIDevice.current.userInterfaceIdiom == .pad ? "iPad" : "iPhone").").font(Fonts.body).foregroundStyle(Theme.muted)
            VStack(spacing: 0) {
                ForEach(Array(model.limitDevices.enumerated()), id: \.element.id) { i, d in
                    if i > 0 { Divider().overlay(Theme.line) }
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(d.label).font(Fonts.bodySemibold).foregroundStyle(Theme.ink)
                            Text(d.active == true ? "In use now" : "Last used \(dateText(d.last_seen_at))").font(Fonts.small).foregroundStyle(Theme.muted)
                        }
                        Spacer()
                        Button(busy == d.id ? "Removing…" : "Remove") { remove(d) }.font(Fonts.bodySemibold).foregroundStyle(Theme.blue).disabled(busy != nil)
                    }
                    .padding(.horizontal, 16).padding(.vertical, 12)
                }
            }
            .card()
            if let note { Note(note, .warn) }
            Spacer()
            MainButton("Sign out", filled: false) { Task { await model.signOut() } }
        }
        .padding(24).frame(maxWidth: 480)
    }

    private func remove(_ d: Device) {
        busy = d.id; note = nil
        Task {
            defer { busy = nil }
            do {
                let r = try await model.api.removeDevice(d.id)
                switch r.status {
                case "removed": await model.gate()
                case "swap_limit": note = "You can remove a device again on \(shortDate(r.next_allowed_at))."
                default: model.limitDevices.removeAll { $0.id == d.id }
                }
            } catch { note = error.localizedDescription }
        }
    }
}

/// The account is in use on the other device. Taking over stops that one.
struct LockedView: View {
    @Environment(AppModel.self) private var model
    let activeLabel: String?
    @State private var busy = false
    @State private var note: String?

    var body: some View {
        MessagePage(title: "Your account is active on \(activeLabel ?? "another device")", text: "Use it here instead, and the other device will stop.") {
            if let note { Note(note, .warn) }
            MainButton("Use it here", busy: busy) {
                busy = true
                Task { defer { busy = false }; await model.gate(); if let e = model.gateError { note = e } }
            }
            MainButton("Sign out", filled: false) { Task { await model.signOut() } }
        }
    }
}

func dateText(_ ms: Double?) -> String {
    guard let ms, ms > 0 else { return "" }
    let f = DateFormatter()
    f.dateFormat = "d MMM yyyy"
    return f.string(from: Date(timeIntervalSince1970: ms / 1000))
}
