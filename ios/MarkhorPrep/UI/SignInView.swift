import AuthenticationServices
import SwiftUI

/// The first page a signed-out student sees: the markhor, the headline, and the ways in.
struct SignInView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.colorScheme) private var scheme
    @State private var busy = false
    @State private var error: String?
    @State private var page: Page?

    enum Page: Identifiable { case email, signUp, forgot; var id: Self { self } }

    var body: some View {
        VStack(spacing: 0) {
            Spacer(minLength: 24)
            VStack(spacing: 28) {
                Image("Logo").resizable().scaledToFit().frame(height: 58).foregroundStyle(Theme.blue)
                    .frame(width: 96, height: 96).card(26)
                (Text("Practice smart.\n") + Text("Walk in ready.").foregroundColor(Theme.faint))
                    .font(Fonts.font(34, .extrabold, relativeTo: .largeTitle)).tracking(-1.1).foregroundStyle(Theme.ink)
                    .multilineTextAlignment(.center)
                Text("MDCAT, NUMS and AKU questions, every answer explained.").font(Fonts.body).foregroundStyle(Theme.muted)
                    .multilineTextAlignment(.center).frame(maxWidth: 280)
            }
            Spacer(minLength: 24)
            VStack(spacing: 12) {
                if let error { Note(error, .bad) }
                SignInWithAppleButton(.continue) { r in
                    r.requestedScopes = [.fullName, .email]
                } onCompletion: { result in
                    switch result {
                    case .success(let auth):
                        guard let c = AppleCredential(auth) else { error = "Apple sign-in didn't complete. Please try again."; return }
                        run { _ = try await model.api.apple(idToken: c.idToken, name: c.name) }
                    case .failure(let e):
                        if (e as? ASAuthorizationError)?.code != .canceled { error = "Apple sign-in didn't complete. Please try again." }
                    }
                }
                .signInWithAppleButtonStyle(scheme == .dark ? .white : .black)
                .frame(height: 54)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .disabled(busy)

                if GoogleAuth.available {
                    Button {
                        run {
                            guard let token = try await GoogleAuth.idToken() else { throw CancellationError() }
                            _ = try await model.api.google(idToken: token)
                        }
                    } label: {
                        HStack(spacing: 10) {
                            GoogleMark().frame(width: 18, height: 18)
                            Text("Continue with Google").font(Fonts.font(16, .semibold, relativeTo: .headline))
                        }
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .foregroundStyle(Theme.ink)
                        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Theme.card))
                        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(Theme.line, lineWidth: 1))
                    }
                    .buttonStyle(Pressable())
                    .disabled(busy)
                }

                Button("Use email instead") { page = .email }
                    .font(Fonts.font(15, .semibold)).foregroundStyle(Theme.blue).frame(height: 48)
                Text("By continuing you accept the Terms and Privacy Policy.")
                    .font(Fonts.font(12, .regular, relativeTo: .caption)).foregroundStyle(Theme.muted).multilineTextAlignment(.center)
            }
            .overlay { if busy { ProgressView().tint(Theme.blue) } }
        }
        .padding(.horizontal, 24).padding(.bottom, 20)
        .frame(maxWidth: 480)
        .sheet(item: $page) { p in
            NavigationStack {
                switch p {
                case .email: EmailSignIn(page: $page)
                case .signUp: SignUpView(page: $page)
                case .forgot: ForgotView()
                }
            }
            .environment(model)
        }
    }

    private func run(_ work: @escaping () async throws -> Void) {
        busy = true; error = nil
        Task {
            defer { busy = false }
            do {
                try await work()
                await model.afterSignIn()
            } catch is CancellationError {
            } catch let e as APIError { error = e.message
            } catch { self.error = "Sign-in didn't complete. Please try again." }
        }
    }
}

/// Google's four-colour G, drawn from its published shape.
struct GoogleMark: View {
    var body: some View {
        ZStack {
            path("M22 12.2c0-.7-.1-1.4-.2-2H12v3.8h5.6a4.8 4.8 0 0 1-2.1 3.1v2.6h3.4c2-1.8 3.1-4.5 3.1-7.5z", 0x4285F4)
            path("M12 22c2.8 0 5.2-.9 6.9-2.5l-3.4-2.6c-.9.6-2.1 1-3.5 1-2.7 0-5-1.8-5.8-4.3H2.7v2.7A10 10 0 0 0 12 22z", 0x34A853)
            path("M6.2 13.6a6 6 0 0 1 0-3.8V7.1H2.7a10 10 0 0 0 0 9.2z", 0xFBBC05)
            path("M12 5.9c1.5 0 2.9.5 4 1.5l3-3A10 10 0 0 0 2.7 7.1l3.5 2.7C7 7.6 9.3 5.9 12 5.9z", 0xEA4335)
        }
        .accessibilityHidden(true)
    }

    private func path(_ d: String, _ hex: UInt32) -> some View {
        GeometryReader { g in
            let s = min(g.size.width, g.size.height) / 24
            SVGPath.parse(d).applying(CGAffineTransform(scaleX: s, y: s)).fill(Color(UIColor(hex: hex)))
        }
    }
}

struct EmailSignIn: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @Binding var page: SignInView.Page?
    @State private var email = ""
    @State private var password = ""
    @State private var busy = false
    @State private var error: String?
    @State private var info: String?
    @State private var unconfirmed = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("Welcome back. Pick up where you left off.").font(Fonts.body).foregroundStyle(Theme.muted)
                Field(label: "Email", text: $email, keyboard: .emailAddress, content: .username)
                Field(label: "Password", text: $password, secure: true, content: .password)
                if let error { Note(error, .bad) }
                if let info { Note(info, .good) }
                if unconfirmed {
                    Button("Send the link again") {
                        Task {
                            do { _ = try await model.api.resend(email: email); info = "Check your email for a new link."; error = nil; unconfirmed = false }
                            catch { self.error = error.localizedDescription }
                        }
                    }.font(Fonts.bodySemibold)
                }
                MainButton("Sign in", busy: busy, enabled: !email.isEmpty && !password.isEmpty) {
                    busy = true; error = nil; info = nil; unconfirmed = false
                    Task {
                        defer { busy = false }
                        do {
                            _ = try await model.api.signIn(email: email.trimmingCharacters(in: .whitespaces), password: password)
                            dismiss()
                            await model.afterSignIn()
                        } catch let e as APIError {
                            error = e.message; unconfirmed = e.code == "email_not_confirmed"
                        } catch { self.error = APIError.offline.message }
                    }
                }
                HStack {
                    Button("Create an account") { page = .signUp }.foregroundStyle(Theme.blue)
                    Spacer()
                    if model.auth?.passwordReset == true { Button("Forgot password?") { page = .forgot }.foregroundStyle(Theme.muted) }
                }
                .font(Fonts.bodySemibold).padding(.top, 4)
            }
            .padding(20)
        }
        .background(Theme.bg)
        .navigationTitle("Sign in")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }
}

struct SignUpView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @Binding var page: SignInView.Page?
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var busy = false
    @State private var error: String?
    @State private var checkEmail = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                if checkEmail {
                    Text("We sent a link to \(email). Open it, then sign in here.").font(Fonts.body).foregroundStyle(Theme.muted)
                    MainButton("Sign in") { page = .email }
                } else {
                    Text("Free to start. No card needed.").font(Fonts.body).foregroundStyle(Theme.muted)
                    Field(label: "Your name", text: $name, content: .name)
                    Field(label: "Email", text: $email, keyboard: .emailAddress, content: .username)
                    Field(label: "Password (8 or more characters)", text: $password, secure: true, content: .newPassword)
                    if let error { Note(error, .bad) }
                    MainButton("Create account", busy: busy, enabled: !name.isEmpty && !email.isEmpty && password.count >= 8) {
                        busy = true; error = nil
                        Task {
                            defer { busy = false }
                            do {
                                let r = try await model.api.signUp(name: name, email: email.trimmingCharacters(in: .whitespaces), password: password)
                                if r.status == "check_email" { checkEmail = true } else { dismiss(); await model.afterSignIn() }
                            } catch let e as APIError { error = e.message } catch { self.error = APIError.offline.message }
                        }
                    }
                    Button("I already have an account") { page = .email }.font(Fonts.bodySemibold).foregroundStyle(Theme.blue)
                }
            }
            .padding(20)
        }
        .background(Theme.bg)
        .navigationTitle(checkEmail ? "Check your email" : "Create your account")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }
}

struct ForgotView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var email = ""
    @State private var busy = false
    @State private var sent = false
    @State private var error: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("We'll email you a link. Open it to choose a new password, then sign in here.").font(Fonts.body).foregroundStyle(Theme.muted)
                Field(label: "Email", text: $email, keyboard: .emailAddress, content: .username)
                if let error { Note(error, .bad) }
                if sent { Note("If that email has an account, a link is on its way.", .good) }
                MainButton("Send link", busy: busy, enabled: !email.isEmpty) {
                    busy = true; error = nil
                    Task {
                        defer { busy = false }
                        do { _ = try await model.api.forgot(email: email); sent = true } catch { self.error = error.localizedDescription }
                    }
                }
            }
            .padding(20)
        }
        .background(Theme.bg)
        .navigationTitle("Reset your password")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }
}
