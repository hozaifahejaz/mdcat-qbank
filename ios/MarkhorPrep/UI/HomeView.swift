import SwiftUI

struct HomeView: View {
    @Environment(AppModel.self) private var model
    let onPractice: (String?) -> Void
    @State private var dash: Dashboard?
    @State private var error: String?
    @State private var showAccount = false
    @State private var showProgress = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    VStack(alignment: .leading, spacing: 0) {
                        Text(Date.now.formatted(.dateTime.weekday(.wide))).font(Fonts.font(14, .medium, relativeTo: .subheadline)).foregroundStyle(Theme.muted)
                        Text(model.user?.firstName.isEmpty == false ? "Hi, \(model.user!.firstName)" : "Hi")
                            .font(Fonts.font(32, .extrabold, relativeTo: .largeTitle)).tracking(-1.1).foregroundStyle(Theme.ink)
                    }
                    Spacer()
                    Button { showAccount = true } label: {
                        Text(String(model.user?.name.prefix(1) ?? "·").uppercased())
                            .font(Fonts.font(16, .bold)).foregroundStyle(Theme.blue)
                            .frame(width: 44, height: 44).background(Circle().fill(Theme.blueSoft))
                    }
                    .accessibilityLabel("Account and settings")
                }
                if let dash {
                    ResumeCard(dash: dash, onResume: { model.openTest = $0 }, onStart: { onPractice(dash.bank) })
                    HStack(spacing: 12) {
                        let week = (dash.daily ?? []).suffix(7)
                        let answered = week.reduce(0) { $0 + ($1.answered ?? 0) }
                        let correct = week.reduce(0) { $0 + ($1.correct ?? 0) }
                        StatCard(value: "\(dash.daily?.last?.answered ?? 0)", label: "answered today", color: Theme.ink) { showProgress = true }
                        StatCard(value: answered > 0 ? "\(pct(correct, answered))%" : "–", label: "right this week", color: answered > 0 ? Theme.good : Theme.muted) { showProgress = true }
                    }
                    if let subjects = dash.subjects, !subjects.isEmpty {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Subjects").font(Fonts.headline).foregroundStyle(Theme.ink).padding(.bottom, 6)
                            ForEach(subjects, id: \.subject) { s in
                                let done = s.available > 0 ? Double(s.answered) / Double(s.available) : 0
                                Button { onPractice(dash.bank) } label: {
                                    HStack(spacing: 12) {
                                        SubjectTile(subject: s.subject, size: 38)
                                        VStack(spacing: 7) {
                                            HStack {
                                                Text(s.subject).font(Fonts.bodySemibold).foregroundStyle(Theme.ink)
                                                Spacer()
                                                Text("\(Int((min(1, done) * 100).rounded()))%").font(Fonts.font(13, .medium)).foregroundStyle(Theme.muted)
                                            }
                                            Bar(value: done, color: Theme.subject(s.subject))
                                        }
                                    }
                                    .padding(.vertical, 6)
                                }
                                .buttonStyle(Pressable())
                            }
                        }
                    }
                } else if let error {
                    ErrorState(message: error) { Task { await load() } }
                } else {
                    Loading().frame(height: 240)
                }
            }
            .padding(.horizontal, 20).padding(.top, 8).padding(.bottom, 24)
        }
        .background(Theme.bg)
        .toolbar(.hidden, for: .navigationBar)
        .refreshable { await load() }
        .task { if dash == nil { await load() } }
        .onChange(of: model.openTest) { _, now in if now == nil { Task { await load() } } }
        .navigationDestination(isPresented: $showAccount) { AccountView() }
        .navigationDestination(isPresented: $showProgress) { ProgressPage() }
    }

    private func load() async {
        do { dash = try await model.api.dashboard(); error = nil } catch { if dash == nil { self.error = error.localizedDescription } }
    }
}

/// The open test to go back to, or a way to start one.
struct ResumeCard: View {
    let dash: Dashboard
    let onResume: (String) -> Void
    let onStart: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            if let r = dash.resume, let id = r.attemptId {
                Text("Pick up where you stopped").font(Fonts.font(13, .medium)).opacity(0.8)
                VStack(alignment: .leading, spacing: 2) {
                    Text(r.title).font(Fonts.font(24, .extrabold, relativeTo: .title)).tracking(-0.7).lineLimit(2)
                    Text("\(r.done ?? 0) of \(r.total ?? 0) answered").font(Fonts.small).opacity(0.8)
                }
                Bar(value: (r.total ?? 0) > 0 ? Double(r.done ?? 0) / Double(r.total ?? 1) : 0, color: .white, track: .white.opacity(0.25), height: 6)
                white("Continue") { onResume(id) }
            } else {
                Text((dash.dailyGoal ?? 0) > 0 ? "Today's goal: \(dash.dailyGoal!) questions" : "Ready when you are").font(Fonts.font(13, .medium)).opacity(0.8)
                Text("Build a test from any chapter").font(Fonts.font(24, .extrabold, relativeTo: .title)).tracking(-0.7)
                white("Start practicing", onStart)
            }
        }
        .foregroundStyle(.white)
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(Theme.blue))
    }

    private func white(_ title: String, _ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title).font(Fonts.font(15, .bold)).foregroundStyle(Color(UIColor(hex: 0x2F55F0)))
                .frame(maxWidth: .infinity, minHeight: 46)
                .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(.white))
        }
        .buttonStyle(Pressable())
    }
}

struct StatCard: View {
    let value: String
    let label: String
    let color: Color
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 0) {
                Text(value).font(Fonts.font(26, .extrabold, relativeTo: .title)).tracking(-0.8).foregroundStyle(color)
                Text(label).font(Fonts.font(13, .regular, relativeTo: .footnote)).foregroundStyle(Theme.muted)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .card()
        }
        .buttonStyle(Pressable())
        .accessibilityHint("See progress")
    }
}

/// Progress: the last two weeks and each subject's chapters.
struct ProgressPage: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var dash: Dashboard?

    var body: some View {
        VStack(spacing: 0) {
            TopBar("Progress", onBack: { dismiss() })
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let dash {
                        let days = (dash.daily ?? []).suffix(14)
                        let top = max(1, days.map { $0.answered ?? 0 }.max() ?? 1)
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Last 14 days").font(Fonts.headline).foregroundStyle(Theme.ink)
                            HStack(alignment: .bottom, spacing: 6) {
                                ForEach(Array(days.enumerated()), id: \.offset) { i, d in
                                    let n = d.answered ?? 0
                                    RoundedRectangle(cornerRadius: 4).fill(i == days.count - 1 ? Theme.blue : (n > 0 ? Theme.ink.opacity(0.45) : Theme.line))
                                        .frame(height: max(4, 90 * CGFloat(n) / CGFloat(top)))
                                        .frame(maxWidth: .infinity)
                                }
                            }
                            .frame(height: 90, alignment: .bottom)
                        }
                        .padding(16).card()
                        ForEach(dash.subjects ?? [], id: \.subject) { s in
                            VStack(alignment: .leading, spacing: 10) {
                                HStack(spacing: 12) {
                                    SubjectTile(subject: s.subject, size: 32)
                                    Text(s.subject).font(Fonts.headline).foregroundStyle(Theme.ink)
                                }
                                ForEach(s.chapters ?? [], id: \.chapter) { c in
                                    let a = c.answered ?? 0
                                    HStack {
                                        Text(c.chapter).font(Fonts.small).foregroundStyle(Theme.ink).lineLimit(1)
                                        Spacer()
                                        Text(a > 0 ? "\(pct(c.correct ?? 0, a))% right · \(a)" : "Not started").font(Fonts.font(13, .medium)).foregroundStyle(Theme.muted)
                                    }
                                }
                            }
                            .padding(16).card()
                        }
                    } else { Loading().frame(height: 200) }
                }
                .padding(.horizontal, 16).padding(.bottom, 24)
            }
        }
        .background(Theme.bg)
        .toolbar(.hidden, for: .navigationBar)
        .task { dash = try? await model.api.dashboard() }
    }
}
