import SwiftUI

/// The account: name, devices, sign out, delete. Opened from the initial at the top of Home.
struct AccountView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var confirmSignOut = false

    var body: some View {
        VStack(spacing: 0) {
            TopBar("Account", onBack: { dismiss() })
            List {
                Section {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(model.user?.name ?? "").font(Fonts.headline).foregroundStyle(Theme.ink)
                        Text(model.user?.email ?? model.user?.phone ?? "").font(Fonts.small).foregroundStyle(Theme.muted)
                        Text(model.user?.isFree == false ? "Pass active" : "Free account").font(Fonts.small).foregroundStyle(Theme.muted)
                    }
                    if model.user?.isFree != false { Text(passSentence).font(Fonts.small).foregroundStyle(Theme.muted) }
                }
                Section {
                    NavigationLink("Edit name") { EditNameView() }
                    NavigationLink("Devices") { DevicesView() }
                    NavigationLink("Progress") { ProgressPage() }
                }
                .font(Fonts.body)
                if let s = model.config?.support {
                    Section {
                        if let w = s.whatsapp?.filter(\.isNumber), !w.isEmpty, let url = URL(string: "https://wa.me/\(w)") { Link("Help on WhatsApp", destination: url) }
                        if let e = s.email, !e.isEmpty, let url = URL(string: "mailto:\(e)") { Link("Email us", destination: url) }
                    }
                    .font(Fonts.body)
                }
                Section {
                    Button("Sign out") { confirmSignOut = true }.foregroundStyle(Theme.ink)
                    NavigationLink("Delete account") { DeleteAccountView() }.foregroundStyle(Theme.bad)
                }
                .font(Fonts.body)
            }
            .scrollContentBackground(.hidden)
        }
        .background(Theme.bg)
        .toolbar(.hidden, for: .navigationBar)
        .confirmationDialog("Sign out of Markhor Prep?", isPresented: $confirmSignOut, titleVisibility: .visible) {
            Button("Sign out", role: .destructive) { Task { await model.signOut() } }
        }
    }
}

struct EditNameView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var busy = false
    @State private var error: String?
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Field(label: "Your name", text: $name, content: .name)
            if let error { Note(error, .bad) }
            MainButton("Save", busy: busy, enabled: !name.trimmingCharacters(in: .whitespaces).isEmpty) {
                busy = true
                Task {
                    defer { busy = false }
                    do { if let u = try await model.api.rename(name) { model.user = u }; dismiss() } catch { self.error = error.localizedDescription }
                }
            }
            Spacer()
        }
        .padding(20).background(Theme.bg)
        .navigationTitle("Edit name")
        .onAppear { name = model.user?.name ?? "" }
    }
}

struct DevicesView: View {
    @Environment(AppModel.self) private var model
    @State private var list: [Device]?
    @State private var note: String?
    var body: some View {
        List {
            if let note { Text(note).font(Fonts.small).foregroundStyle(Theme.warn) }
            ForEach(list ?? []) { d in
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(d.label).font(Fonts.bodySemibold)
                        Text(d.active == true ? "In use now" : "Last used \(dateText(d.last_seen_at))").font(Fonts.small).foregroundStyle(Theme.muted)
                    }
                    Spacer()
                    if d.active != true {
                        Button("Remove") {
                            Task {
                                do {
                                    let r = try await model.api.removeDevice(d.id)
                                    if r.status == "swap_limit" { note = "You can remove a device again on \(shortDate(r.next_allowed_at))." } else { list = r.devices ?? list?.filter { $0.id != d.id } }
                                } catch { note = error.localizedDescription }
                            }
                        }
                        .foregroundStyle(Theme.blue)
                    }
                }
            }
        }
        .navigationTitle("Devices")
        .task { list = try? await model.api.devices() }
    }
}

/// Deleting the account, as the App Store asks apps with sign-up to allow. A password account types its password.
struct DeleteAccountView: View {
    @Environment(AppModel.self) private var model
    @State private var password = ""
    @State private var busy = false
    @State private var error: String?
    private var hasPassword: Bool { model.user?.methods?.contains("email") ?? (model.user?.email != nil) }
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("This deletes your account, your answers, tests and saved questions for good. It can't be undone.").font(Fonts.body).foregroundStyle(Theme.ink)
            if hasPassword { Field(label: "Your password", text: $password, secure: true, content: .password) }
            if let error { Note(error, .bad) }
            Button {
                busy = true
                Task {
                    defer { busy = false }
                    do { try await model.api.deleteAccount(password: hasPassword ? password : nil); await model.signOut() }
                    catch { self.error = error.localizedDescription }
                }
            } label: {
                Text(busy ? "Deleting…" : "Delete my account").font(Fonts.button).foregroundStyle(.white)
                    .frame(maxWidth: .infinity, minHeight: 56).background(RoundedRectangle(cornerRadius: 16).fill(Theme.bad))
            }
            .disabled(busy || (hasPassword && password.isEmpty))
            Spacer()
        }
        .padding(20).background(Theme.bg)
        .navigationTitle("Delete account")
    }
}
