import SwiftUI

/// The one sentence the app may say about paying. Nothing in it can be tapped.
let passSentence = "Get a pass on our website to open this."

/// The main button: a rounded rectangle, solid blue or outlined. Never pill-shaped.
struct MainButton: View {
    let title: String
    var filled = true
    var busy = false
    var enabled = true
    var height: CGFloat = 56
    let action: () -> Void

    init(_ title: String, filled: Bool = true, busy: Bool = false, enabled: Bool = true, height: CGFloat = 56, action: @escaping () -> Void) {
        self.title = title; self.filled = filled; self.busy = busy; self.enabled = enabled; self.height = height; self.action = action
    }

    var body: some View {
        Button(action: action) {
            ZStack {
                if busy { ProgressView().tint(filled ? .white : Theme.muted) } else {
                    Text(title).font(filled ? Fonts.button : Fonts.font(16, .semibold, relativeTo: .headline)).lineLimit(1).minimumScaleFactor(0.8)
                }
            }
            .frame(maxWidth: .infinity, minHeight: height)
            .foregroundStyle(filled ? Color.white : (enabled ? Theme.ink : Theme.muted))
            .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(filled ? (enabled ? Theme.blue : Theme.line) : Color.clear))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).strokeBorder(filled ? Color.clear : Theme.outline, lineWidth: 1))
            .contentShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(Pressable())
        .disabled(!enabled || busy)
    }
}

/// A light press: slightly dimmed while held. No fades between pages.
struct Pressable: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.opacity(configuration.isPressed ? 0.75 : 1)
    }
}

/// A white card with the website's soft shadow (a thin ring in dark mode).
struct CardBackground: ViewModifier {
    var radius: CGFloat = 18
    @Environment(\.colorScheme) private var scheme
    func body(content: Content) -> some View {
        content
            .background(RoundedRectangle(cornerRadius: radius, style: .continuous).fill(Theme.card))
            .overlay(RoundedRectangle(cornerRadius: radius, style: .continuous).strokeBorder(scheme == .dark ? Theme.cardRing : .clear, lineWidth: 1))
            .shadow(color: scheme == .dark ? .clear : Color(red: 0.06, green: 0.07, blue: 0.08).opacity(0.10), radius: 14, y: 6)
    }
}

extension View {
    func card(_ radius: CGFloat = 18) -> some View { modifier(CardBackground(radius: radius)) }
}

/// The page title row: big bold title, and a back arrow on pages below the tabs.
struct TopBar<Trailing: View>: View {
    let title: String
    var onBack: (() -> Void)? = nil
    @ViewBuilder var trailing: Trailing

    var body: some View {
        HStack(spacing: 8) {
            if let onBack {
                Button(action: onBack) { Icon(glyph: .back, size: 22, weight: 2).frame(width: 44, height: 44) }
                    .foregroundStyle(Theme.ink).accessibilityLabel("Back")
            }
            Text(title).font(Fonts.title).foregroundStyle(Theme.ink).lineLimit(1)
            Spacer(minLength: 0)
            trailing
        }
        .padding(.horizontal, onBack == nil ? 16 : 6)
        .frame(height: 64)
    }
}

extension TopBar where Trailing == EmptyView {
    init(_ title: String, onBack: (() -> Void)? = nil) { self.title = title; self.onBack = onBack; self.trailing = EmptyView() }
}

/// A message in a soft box: good, bad, warn or plain.
struct Note: View {
    enum Kind { case plain, good, bad, warn }
    let text: String
    var kind: Kind = .plain
    init(_ text: String, _ kind: Kind = .plain) { self.text = text; self.kind = kind }
    var body: some View {
        Text(text).font(Fonts.small).foregroundStyle(Theme.ink)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 12).padding(.vertical, 10)
            .background(RoundedRectangle(cornerRadius: 12).fill(fill))
    }

    private var fill: Color {
        switch kind {
        case .good: Theme.goodSoft
        case .bad: Theme.badSoft
        case .warn: Theme.warnSoft
        case .plain: Theme.blueSoft
        }
    }
}

struct PassLine: View {
    var body: some View {
        Label { Text(passSentence).font(Fonts.small) } icon: { Image(systemName: "lock.fill").font(.footnote) }
            .foregroundStyle(Theme.muted)
    }
}

struct Loading: View {
    var body: some View { ProgressView().tint(Theme.blue).frame(maxWidth: .infinity, maxHeight: .infinity) }
}

/// A failed load: the server's message and a way to try again.
struct ErrorState: View {
    let message: String
    var retry: (() -> Void)?
    var body: some View {
        VStack(spacing: 16) {
            Text(message).font(Fonts.body).foregroundStyle(Theme.ink).multilineTextAlignment(.center)
            if let retry { MainButton("Try again", filled: false, height: 48, action: retry).frame(maxWidth: 220) }
        }
        .padding(24).frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct EmptyState: View {
    let title: String
    let text: String
    var body: some View {
        VStack(spacing: 6) {
            Text(title).font(Fonts.headline).foregroundStyle(Theme.ink)
            Text(text).font(Fonts.small).foregroundStyle(Theme.muted)
        }
        .multilineTextAlignment(.center).padding(.vertical, 32).padding(.horizontal, 16).frame(maxWidth: .infinity)
    }
}

/// A thin progress bar with rounded ends.
struct Bar: View {
    let value: Double
    var color: Color = Theme.blue
    var track: Color = Theme.line
    var height: CGFloat = 5
    var body: some View {
        GeometryReader { g in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: height / 2).fill(track)
                RoundedRectangle(cornerRadius: height / 2).fill(color).frame(width: g.size.width * min(1, max(0, value)))
            }
        }
        .frame(height: height)
        .accessibilityValue("\(Int((value * 100).rounded())) percent")
    }
}

/// Text fields in the app's style, with the label above.
struct Field: View {
    let label: String
    @Binding var text: String
    var secure = false
    var keyboard: UIKeyboardType = .default
    var content: UITextContentType? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).font(Fonts.label).foregroundStyle(Theme.muted)
            Group {
                if secure { SecureField("", text: $text) } else { TextField("", text: $text).keyboardType(keyboard).textInputAutocapitalization(keyboard == .emailAddress ? .never : .sentences) }
            }
            .textContentType(content)
            .autocorrectionDisabled(keyboard == .emailAddress || secure)
            .font(Fonts.body)
            .padding(.horizontal, 14).frame(height: 52)
            .background(RoundedRectangle(cornerRadius: 12).fill(Theme.card))
            .overlay(RoundedRectangle(cornerRadius: 12).strokeBorder(Theme.outline, lineWidth: 1))
        }
    }
}

func pct(_ n: Int, _ of: Int) -> Int { of <= 0 ? 0 : Int((Double(n) * 100 / Double(of)).rounded()) }

/// "16 Nov 2026" from an ISO date.
func shortDate(_ iso: String?) -> String {
    guard let iso, iso.count >= 10 else { return "" }
    let months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
    let p = iso.prefix(10).split(separator: "-")
    guard p.count == 3, let m = Int(p[1]), let d = Int(p[2]) else { return String(iso.prefix(10)) }
    return "\(d) \(months[max(0, min(11, m - 1))]) \(p[0])"
}
