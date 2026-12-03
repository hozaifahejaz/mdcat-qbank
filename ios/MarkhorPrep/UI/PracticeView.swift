import SwiftUI

/// What the student picked, as on the website: some whole subjects, or some chapters of one subject.
struct Selection: Equatable {
    var subjects: Set<String> = []
    var chapterOf: String?
    var chapters: Set<String> = []

    var subjectList: [String] { chapterOf.map { [$0] } ?? Array(subjects) }

    mutating func toggle(subject s: String) {
        if chapterOf == s { chapterOf = nil; chapters = []; return }
        chapterOf = nil; chapters = []
        if subjects.contains(s) { subjects.remove(s) } else { subjects.insert(s) }
    }

    mutating func toggle(chapter c: String, of s: String, all: [String]) {
        if chapterOf != s { chapterOf = s; chapters = []; subjects = [] }
        if chapters.contains(c) { chapters.remove(c) } else { chapters.insert(c) }
        // Every chapter ticked is the whole book; none ticked is nothing.
        if chapters.count == all.count { chapterOf = nil; chapters = []; subjects = [s] }
        else if chapters.isEmpty { chapterOf = nil }
    }
}

struct PracticeView: View {
    @Environment(AppModel.self) private var model
    let initialBank: String?
    @State private var bankId = "mdcat"
    @State private var catalog: Catalog?
    @State private var sel = Selection()
    @State private var count = 20
    @State private var tutor = true
    @State private var timed = false
    @State private var busy = false
    @State private var error: APIError?
    @State private var chaptersFor: BankSubject?

    private var bank: Bank? { model.banks.first { $0.id == bankId } }
    private var paid: Bool { catalog?.paid ?? false }
    private var open: Int { catalog?.counts(subjects: sel.subjectList, chapters: Array(sel.chapters)).open ?? 0 }
    private var starts: Int { paid ? count : min(count, open) }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Practice").font(Fonts.font(32, .extrabold, relativeTo: .largeTitle)).tracking(-1.1).foregroundStyle(Theme.ink)
                    if model.banks.count > 1 { ExamPicker(banks: model.banks, selected: $bankId) }
                    if let bank {
                        VStack(spacing: 0) {
                            ForEach(Array(bank.subjects.enumerated()), id: \.element.name) { i, s in
                                SubjectRow(subject: s, sel: sel, last: i == bank.subjects.count - 1, onToggle: { sel.toggle(subject: s.name) }, onChapters: { chaptersFor = s })
                            }
                        }
                        .padding(.horizontal, 16).padding(.vertical, 4).card()
                    }
                    if !paid, let c = catalog {
                        let n = c.counts(subjects: sel.subjectList, chapters: Array(sel.chapters))
                        if n.open < n.total { PassLine() }
                    }
                    VStack(spacing: 0) {
                        HStack {
                            Text("Questions").font(Fonts.bodySemibold).foregroundStyle(Theme.ink)
                            Spacer()
                            HStack(spacing: 14) {
                                Step("−", "Fewer questions", enabled: count > 5) { count = max(5, count - 5) }
                                Text("\(count)").font(Fonts.font(17, .bold)).monospacedDigit().frame(minWidth: 26)
                                Step("+", "More questions", enabled: count < 100) { count = min(100, count + 5) }
                            }
                        }
                        .frame(height: 56)
                        Divider().overlay(Theme.line)
                        Toggle("Explain as I go", isOn: $tutor).font(Fonts.bodySemibold).frame(height: 56).tint(Theme.good)
                        Divider().overlay(Theme.line)
                        Toggle("A minute a question", isOn: $timed).font(Fonts.bodySemibold).frame(height: 56).tint(Theme.good)
                    }
                    .foregroundStyle(Theme.ink)
                    .padding(.horizontal, 16).padding(.vertical, 4).card()
                    if let error {
                        Note(error.message, error.code == "needs_pass" ? .warn : .bad)
                        if error.code == "needs_pass" { PassLine() }
                    }
                    MainButton(open == 0 && catalog != nil ? "Nothing matches" : "Start \(starts) question\(starts == 1 ? "" : "s")", busy: busy, enabled: catalog == nil || open > 0) { start() }
                }
                .padding(.horizontal, 20).padding(.top, 8).padding(.bottom, 24)
            }
        }
        .background(Theme.bg)
        .toolbar(.hidden, for: .navigationBar)
        .task {
            if let b = initialBank ?? UserDefaults.standard.string(forKey: "lastBank"), model.banks.contains(where: { $0.id == b }) { bankId = b }
            else if let first = model.banks.first, !model.banks.contains(where: { $0.id == bankId }) { bankId = first.id }
            await loadCatalog()
        }
        .onChange(of: bankId) { _, b in
            UserDefaults.standard.set(b, forKey: "lastBank")
            sel = Selection(); catalog = nil
            Task { await loadCatalog() }
        }
        .sheet(item: $chaptersFor) { s in
            NavigationStack { ChapterList(subject: s, catalog: catalog, paid: paid, sel: $sel) }
        }
    }

    private func loadCatalog() async {
        let id = bankId
        if let c = try? await model.api.catalog(id), id == bankId { catalog = c }
    }

    private func start() {
        busy = true; error = nil
        let subjects = sel.subjectList
        let r = StartRequest(kind: "practice", bank: bankId, subject: subjects.count == 1 ? subjects[0] : nil, subjects: subjects.count > 1 ? subjects : nil,
                             chapters: sel.chapters.isEmpty ? nil : Array(sel.chapters), tutor: tutor, timed: timed, count: count)
        Task { error = await startTest(model, r); busy = false }
    }
}

/// The exams as one segmented control: rounded rectangles, never pills.
struct ExamPicker: View {
    let banks: [Bank]
    @Binding var selected: String
    var body: some View {
        HStack(spacing: 2) {
            ForEach(banks) { b in
                let on = b.id == selected
                Button { selected = b.id } label: {
                    Text(b.shortName).font(Fonts.font(14, on ? .bold : .semibold)).lineLimit(1)
                        .foregroundStyle(on ? Theme.ink : Theme.muted)
                        .frame(maxWidth: .infinity, minHeight: 34)
                        .background(RoundedRectangle(cornerRadius: 9, style: .continuous).fill(on ? Theme.card : .clear).shadow(color: .black.opacity(on ? 0.12 : 0), radius: 1.5, y: 1))
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(on ? [.isSelected, .isButton] : .isButton)
            }
        }
        .padding(3)
        .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Theme.bar))
    }
}

private struct SubjectRow: View {
    let subject: BankSubject
    let sel: Selection
    let last: Bool
    let onToggle: () -> Void
    let onChapters: () -> Void

    var body: some View {
        let whole = sel.subjects.contains(subject.name)
        let some = sel.chapterOf == subject.name
        HStack(spacing: 12) {
            Button(action: onToggle) {
                HStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 3).fill(Theme.subject(subject.name)).frame(width: 10, height: 10)
                    VStack(alignment: .leading, spacing: 1) {
                        Text(subject.name).font(Fonts.bodySemibold).foregroundStyle(Theme.ink)
                        if some { Text("\(sel.chapters.count) of \(subject.chapters.count) chapters").font(Fonts.font(12, .medium)).foregroundStyle(Theme.muted) }
                    }
                    Spacer()
                    Circle().fill(whole || some ? Theme.blue : .clear)
                        .overlay(Circle().strokeBorder(whole || some ? Theme.blue : Theme.outline, lineWidth: 1.5))
                        .overlay(Icon(glyph: .tick, size: 14, weight: 3).foregroundStyle(.white).opacity(whole || some ? 1 : 0))
                        .frame(width: 24, height: 24)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityAddTraits(whole ? .isSelected : [])
            Button(action: onChapters) { Icon(glyph: .chevron, size: 16, weight: 2.2).foregroundStyle(Theme.faint).frame(width: 32, height: 44) }
                .accessibilityLabel("Pick \(subject.name) chapters")
        }
        .frame(minHeight: 52)
        .overlay(alignment: .bottom) { if !last { Rectangle().fill(Theme.line).frame(height: 1) } }
    }
}

private struct ChapterList: View {
    let subject: BankSubject
    let catalog: Catalog?
    let paid: Bool
    @Binding var sel: Selection
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        List {
            ForEach(Array(subject.chapters.enumerated()), id: \.element) { k, ch in
                let on = sel.subjects.contains(subject.name) || (sel.chapterOf == subject.name && sel.chapters.contains(ch))
                Button {
                    if sel.subjects.contains(subject.name) {
                        // From the whole book to all but this chapter.
                        sel = Selection(subjects: [], chapterOf: subject.name, chapters: Set(subject.chapters).subtracting([ch]))
                    } else { sel.toggle(chapter: ch, of: subject.name, all: subject.chapters) }
                } label: {
                    HStack {
                        Text("\(k + 1). \(ch)").font(Fonts.body).foregroundStyle(Theme.ink)
                        Spacer()
                        let n = catalog?.counts(subjects: [subject.name], chapters: [ch])
                        if let n { Text("\(paid ? n.total : n.open)").font(Fonts.font(13, .semibold)).foregroundStyle(Theme.muted) }
                        Image(systemName: on ? "checkmark.circle.fill" : "circle").foregroundStyle(on ? Theme.blue : Theme.outline)
                    }
                }
            }
        }
        .navigationTitle(subject.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } } }
    }
}

private struct Step: View {
    let text: String
    let label: String
    let enabled: Bool
    let action: () -> Void
    init(_ text: String, _ label: String, enabled: Bool, action: @escaping () -> Void) { self.text = text; self.label = label; self.enabled = enabled; self.action = action }
    var body: some View {
        Button(action: action) {
            Text(text).font(Fonts.font(18, .semibold)).foregroundStyle(enabled ? Theme.ink : Theme.faint)
                .frame(width: 34, height: 34).background(RoundedRectangle(cornerRadius: 10).fill(Theme.bar))
        }
        .buttonStyle(.plain).disabled(!enabled).accessibilityLabel(label)
    }
}

extension BankSubject: Identifiable { var id: String { name } }
