import SwiftUI

let letters = ["A", "B", "C", "D", "E"]
let reportReasons = ["The answer key is wrong", "More than one answer is correct", "The explanation is wrong or unclear", "Typo or formatting problem", "Something else"]

struct PlayerView: View {
    @Environment(AppModel.self) private var app
    @State private var m: PlayerModel
    @AppStorage("textSize") private var size = 0
    @State private var navigator = false
    @State private var reporting = false
    @State private var confirmSubmit = false
    @State private var confirmLeave = false

    init(id: String) { _m = State(initialValue: PlayerModel(id: id)) }

    private var textSize: CGFloat { [17, 19, 21][max(0, min(2, size))] }

    var body: some View {
        Group {
            if let e = m.error {
                VStack(spacing: 0) { top; ErrorState(message: e) { Task { await m.load() } } }
            } else if m.loading || m.current == nil {
                Loading()
            } else {
                content
            }
        }
        .background(Theme.bg.ignoresSafeArea())
        .protected(app.user?.id)
        .task { await m.load() }
        .onChange(of: m.finished) { _, id in
            guard let id else { return }
            m.stop()
            app.openTest = nil
            app.openReview = id
        }
        .onDisappear { m.stop() }
        .sheet(isPresented: $navigator) { NavigatorSheet(m: m) { i in navigator = false; m.go(i) }.presentationDetents([.medium, .large]) }
        .sheet(isPresented: $reporting) { ReportSheet { r, d in reporting = false; m.report(r, d) }.presentationDetents([.medium, .large]) }
        .confirmationDialog("Submit this test?", isPresented: $confirmSubmit, titleVisibility: .visible) {
            Button("Submit") { Task { await m.submit() } }
            Button("Keep going", role: .cancel) {}
        } message: { Text("You've answered \(m.answeredCount) of \(m.items.count). You can't change answers after submitting.") }
        .confirmationDialog("Leave this test?", isPresented: $confirmLeave, titleVisibility: .visible) {
            Button("Leave") { m.stop(); app.openTest = nil }
            Button("Stay", role: .cancel) {}
        } message: { Text("It stays open, so you can come back and finish it.") }
    }

    private var top: some View {
        VStack(spacing: 0) {
            HStack(spacing: 4) {
                Button { confirmLeave = true } label: { Icon(glyph: .back, size: 22, weight: 2).frame(width: 44, height: 44) }
                    .foregroundStyle(Theme.ink).accessibilityLabel("Leave")
                VStack(alignment: .leading, spacing: 0) {
                    if !m.items.isEmpty { Text("\(m.index + 1) of \(m.items.count)").font(Fonts.heading).foregroundStyle(Theme.ink) }
                    if !m.title.isEmpty { Text(m.title).font(Fonts.font(13, .regular)).foregroundStyle(Theme.muted).lineLimit(1) }
                }
                Spacer()
                if m.deadlineAt != nil { Countdown(m: m).font(Fonts.font(16, .bold)) }
                Button { size = (size + 1) % 3 } label: { Icon(glyph: .textSize, size: 22).frame(width: 44, height: 44) }
                    .foregroundStyle(Theme.muted).accessibilityLabel("Text size \(size + 1) of 3")
                if let cur = m.current {
                    Button { m.flag() } label: { Icon(glyph: .flag, size: 21).frame(width: 44, height: 44) }
                        .foregroundStyle(cur.flagged ? Theme.warn : Theme.muted)
                        .accessibilityLabel(cur.flagged ? "Unflag" : "Flag for review")
                }
            }
            .padding(.horizontal, 6).frame(height: 60)
            if !m.items.isEmpty {
                let done = m.tutor ? m.items.filter(\.checked).count : m.answeredCount
                Bar(value: Double(done) / Double(m.items.count), height: 4).padding(.horizontal, 16)
            }
        }
    }

    private var content: some View {
        let cur = m.current!
        let last = m.index == m.items.count - 1
        return VStack(spacing: 0) {
            top
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text([cur.q.subject, cur.q.chapter ?? ""].filter { !$0.isEmpty }.joined(separator: " · "))
                                .font(Fonts.label).foregroundStyle(Theme.muted).lineLimit(1)
                            Spacer()
                            Button { m.bookmark() } label: { Image(systemName: cur.bookmarked ? "bookmark.fill" : "bookmark").frame(width: 44, height: 36) }
                                .foregroundStyle(cur.bookmarked ? Theme.blue : Theme.muted)
                                .accessibilityLabel(cur.bookmarked ? "Remove from saved" : "Save question")
                        }
                        .id("top")
                        // Question text is plain and can't be selected or copied.
                        Text(cur.q.stem).font(Fonts.font(textSize * 1.12, .bold)).tracking(-0.2).lineSpacing(textSize * 0.3).foregroundStyle(Theme.ink)
                        if m.tutor, cur.checked, let reveal = cur.reveal {
                            AnsweredOptions(q: reveal, chosen: cur.answer, stats: cur.stats, size: textSize)
                            ResultLine(q: reveal, chosen: cur.answer, stats: cur.stats, seconds: cur.seconds)
                            Explanation(q: reveal, chosen: cur.answer, size: textSize) { reporting = true }
                        } else {
                            VStack(spacing: 8) {
                                ForEach(Array(cur.q.options.enumerated()), id: \.offset) { k, o in
                                    let selected = m.tutor ? cur.picked == k : cur.answer == k
                                    OptionCard(index: k, text: o, look: selected ? .selected : .plain, size: textSize, crossed: m.crossed[cur.idx]?.contains(k) == true)
                                        .onTapGesture { m.choose(k) }
                                        .onLongPressGesture { m.cross(k) }
                                        .accessibilityAddTraits(selected ? [.isButton, .isSelected] : .isButton)
                                        .accessibilityAction(named: "Cross out") { m.cross(k) }
                                }
                            }
                            if !m.tutor { Text("Hold an option to cross it out.").font(Fonts.font(13, .regular)).foregroundStyle(Theme.muted) }
                        }
                        if let msg = m.message { Note(msg, .warn) }
                    }
                    .padding(16)
                }
                .onChange(of: m.index) { _, _ in proxy.scrollTo("top", anchor: .top) }
            }
            HStack(spacing: 10) {
                Square(glyph: .back, label: "Previous question", enabled: m.index > 0) { m.prev() }
                Square(glyph: .grid, label: "All questions", enabled: true) { navigator = true }
                if m.tutor && !cur.checked {
                    MainButton("Check answer", busy: m.busy, enabled: cur.picked != nil) { m.check() }
                } else if !last {
                    MainButton(m.tutor ? "Next question" : "Next") { m.next() }
                } else if m.tutor {
                    MainButton("Finish", busy: m.busy) { Task { await m.submit() } }
                } else {
                    MainButton("Submit", busy: m.busy) { confirmSubmit = true }
                }
            }
            .padding(.horizontal, 16).padding(.vertical, 10)
        }
    }
}

private struct Square: View {
    let glyph: Glyph
    let label: String
    let enabled: Bool
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Icon(glyph: glyph, size: 22).foregroundStyle(enabled ? Theme.ink : Theme.faint)
                .frame(width: 56, height: 56)
                .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).strokeBorder(Theme.outline, lineWidth: 1))
        }
        .buttonStyle(Pressable()).disabled(!enabled).accessibilityLabel(label)
    }
}

struct Countdown: View {
    let m: PlayerModel
    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { _ in
            let left = m.secondsLeft() ?? 0
            Text(clock(left)).monospacedDigit().foregroundStyle(left < 60 ? Theme.bad : Theme.ink)
        }
    }
}

func clock(_ left: Int) -> String {
    let h = left / 3600, mm = (left % 3600) / 60, s = left % 60
    return h > 0 ? String(format: "%d:%02d:%02d", h, mm, s) : String(format: "%d:%02d", mm, s)
}

/// How an option card is drawn.
enum OptionLook {
    case plain, selected, right, wrong, quiet
    var bg: Color { switch self { case .selected: Theme.blueSoft; case .right: Theme.goodSoft; case .wrong: Theme.badSoft; default: Theme.card } }
    var ring: Color { switch self { case .selected: Theme.blue; case .right: Theme.good; case .wrong: Theme.bad; default: Theme.line } }
    var dot: Color { switch self { case .selected: Theme.blue; case .right: Theme.good; case .wrong: Theme.bad; default: .clear } }
    var fg: Color { self == .quiet ? Theme.muted : Theme.ink }
}

struct OptionCard: View {
    let index: Int
    let text: String
    let look: OptionLook
    let size: CGFloat
    var crossed = false
    var extra: String? = nil

    var body: some View {
        HStack(spacing: 12) {
            Text(letters[index]).font(Fonts.font(13, .bold))
                .foregroundStyle(look.dot == .clear ? Theme.muted : .white)
                .frame(width: 28, height: 28)
                .background(Circle().fill(look.dot))
                .overlay(Circle().strokeBorder(look.dot == .clear ? Theme.outline : look.dot, lineWidth: 1.5))
            (Text(text).foregroundColor(crossed ? Theme.faint : look.fg).strikethrough(crossed)
             + Text(extra.map { "  \($0)" } ?? "").foregroundColor(Theme.muted))
                .font(Fonts.font(size * 0.92, .semibold))
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 14).padding(.vertical, 12)
        .frame(minHeight: 54)
        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(look.bg))
        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(look.ring, lineWidth: look == .selected ? 2 : 1.5))
        .contentShape(RoundedRectangle(cornerRadius: 14))
    }
}

/// The options once the answer is out: green for the key, red for a wrong pick, and how many students chose each.
struct AnsweredOptions: View {
    let q: FullQuestion
    let chosen: Int?
    let stats: Stats?
    let size: CGFloat
    var body: some View {
        VStack(spacing: 8) {
            ForEach(Array(q.options.enumerated()), id: \.offset) { k, o in
                let look: OptionLook = k == q.answer ? .right : (k == chosen ? .wrong : .quiet)
                OptionCard(index: k, text: o, look: look, size: size, extra: stats?.share(k).map { "\($0)%" })
                    .accessibilityLabel("\(letters[k]). \(o). " + (k == q.answer ? (k == chosen ? "Your answer, correct" : "Correct answer") : (k == chosen ? "Your answer, wrong" : "")))
            }
        }
    }
}

struct ResultLine: View {
    let q: FullQuestion
    let chosen: Int?
    let stats: Stats?
    let seconds: Int?
    var body: some View {
        let color = chosen == nil ? Theme.warn : (chosen == q.answer ? Theme.good : Theme.bad)
        HStack(alignment: .top, spacing: 28) {
            VStack(alignment: .leading, spacing: 0) {
                Text(chosen == nil ? "Not answered" : (chosen == q.answer ? "Correct" : "Incorrect")).font(Fonts.headline).foregroundStyle(color)
                Text(chosen != q.answer ? "Answer \(letters[q.answer])" : "your answer").font(Fonts.font(13, .regular)).foregroundStyle(Theme.muted)
            }
            if let s = stats?.share(q.answer) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("\(s)%").font(Fonts.headline).foregroundStyle(Theme.ink)
                    Text("got it right").font(Fonts.font(13, .regular)).foregroundStyle(Theme.muted)
                }
            }
            if let seconds, seconds > 0 {
                VStack(alignment: .leading, spacing: 0) {
                    Text(seconds < 60 ? "\(seconds) sec" : "\(seconds / 60) min \(String(format: "%02d", seconds % 60)) sec").font(Fonts.headline).foregroundStyle(Theme.ink)
                    Text("time spent").font(Fonts.font(13, .regular)).foregroundStyle(Theme.muted)
                }
            }
        }
        .padding(.horizontal, 2)
    }
}

/// Why the key is right, why each other option is wrong, then where it comes from.
struct Explanation: View {
    let q: FullQuestion
    let chosen: Int?
    let size: CGFloat
    var onReport: (() -> Void)?
    var body: some View {
        let f = Fonts.font(size * 0.88, .regular)
        VStack(alignment: .leading, spacing: 10) {
            (Text("\(letters[q.answer]) is right. ").font(Fonts.font(size * 0.88, .bold)).foregroundColor(Theme.good) + Text(q.why ?? "").foregroundColor(Theme.ink))
                .font(f).lineSpacing(size * 0.3)
            ForEach(q.options.indices.filter { $0 != q.answer && q.wrongFor($0) != nil }, id: \.self) { i in
                (Text("Why not \(letters[i])\(i == chosen ? " (your answer)" : ""): ").font(Fonts.font(size * 0.88, .bold)).foregroundColor(i == chosen ? Theme.bad : Theme.ink)
                 + Text(q.wrongFor(i)!).foregroundColor(Theme.muted))
                    .font(f).lineSpacing(size * 0.3)
            }
            if let s = q.source, !s.isEmpty {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Reference").font(Fonts.label).foregroundStyle(Theme.ink)
                    Text(s).font(Fonts.small).foregroundStyle(Theme.muted)
                }
            }
            if let onReport {
                Button("Report a problem with this question", action: onReport).font(Fonts.font(14, .semibold)).foregroundStyle(Theme.muted)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .card()
    }
}

/// The whole test at a glance: the clock on a timed test, then a square per question.
struct NavigatorSheet: View {
    let m: PlayerModel
    let onPick: (Int) -> Void
    private let cols = Array(repeating: GridItem(.flexible(), spacing: 6), count: 10)

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if m.deadlineAt != nil {
                    VStack(spacing: 0) {
                        Countdown(m: m).font(Fonts.font(50, .bold, relativeTo: .largeTitle))
                        Text("left · \(m.answeredCount) of \(m.items.count) answered").font(Fonts.small).foregroundStyle(Theme.muted)
                    }
                } else {
                    Text("Questions").font(Fonts.title).foregroundStyle(Theme.ink).frame(maxWidth: .infinity, alignment: .leading)
                }
                VStack(alignment: .leading, spacing: 14) {
                    LazyVGrid(columns: cols, spacing: 6) {
                        ForEach(m.items) { it in
                            let i = it.idx
                            let pos = m.items.firstIndex { $0.idx == i } ?? 0
                            let right = it.checked && it.reveal != nil && it.answer == it.reveal?.answer
                            let wrong = it.checked && it.reveal != nil && it.answer != it.reveal?.answer
                            let fill: Color = right ? Theme.good : wrong ? Theme.bad : it.flagged ? Theme.warn : it.answer != nil ? Theme.blue : .clear
                            let here = pos == m.index
                            Button { onPick(pos) } label: {
                                Text("\(pos + 1)").font(Fonts.font(11, .bold))
                                    .foregroundStyle(here ? Theme.blue : (fill == .clear ? Theme.muted : .white))
                                    .frame(maxWidth: .infinity).aspectRatio(1, contentMode: .fit)
                                    .background(RoundedRectangle(cornerRadius: 8).fill(here ? .clear : fill))
                                    .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(here ? Theme.blue : (fill == .clear ? Theme.line : .clear), lineWidth: here ? 2 : 1.5))
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Question \(pos + 1)")
                        }
                    }
                    HStack(spacing: 16) {
                        if m.tutor { key(Theme.good, "Right"); key(Theme.bad, "Wrong") } else { key(Theme.blue, "Answered") }
                        key(Theme.warn, "Flagged")
                        key(nil, "Not yet")
                    }
                }
                .padding(16).card(20)
            }
            .padding(16)
        }
        .background(Theme.bg)
    }

    private func key(_ c: Color?, _ label: String) -> some View {
        HStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 3).fill(c ?? .clear).overlay(RoundedRectangle(cornerRadius: 3).strokeBorder(c == nil ? Theme.line : .clear, lineWidth: 1.5)).frame(width: 10, height: 10)
            Text(label).font(Fonts.font(12, .medium)).foregroundStyle(Theme.muted)
        }
    }
}

struct ReportSheet: View {
    let onSend: (String, String) -> Void
    @State private var reason: String?
    @State private var note = ""
    var body: some View {
        NavigationStack {
            Form {
                Section { ForEach(reportReasons, id: \.self) { r in
                    Button { reason = r } label: {
                        HStack { Text(r).foregroundStyle(Theme.ink); Spacer(); if reason == r { Image(systemName: "checkmark").foregroundStyle(Theme.blue) } }
                    }
                } }
                Section("Anything else? (optional)") { TextField("", text: $note, axis: .vertical).lineLimit(3...6) }
            }
            .navigationTitle("Report a problem")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Send") { onSend(reason!, String(note.prefix(1000))) }.disabled(reason == nil) } }
        }
    }
}
