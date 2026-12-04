import SwiftUI

struct PItem: Identifiable {
    var idx: Int
    var q: Question
    var answer: Int?
    var picked: Int?
    var flagged = false
    var checked = false
    var bookmarked = false
    var seconds = 0
    var reveal: FullQuestion?
    var stats: Stats?
    var id: Int { idx }
}

/// One sitting: practice (tutor: check each answer and see why), timed practice, or a mock. The same rules as the
/// website and the Android app: answers are saved as they are picked; practice reads the key ahead so Check shows it
/// at once; a clock that runs out submits.
@MainActor
@Observable
final class PlayerModel {
    let id: String
    let api = API.shared

    var loading = true
    var error: String?
    var title = ""
    var mode = "tutor"
    var items: [PItem] = []
    var index = 0
    var deadlineAt: Double?
    var offset: Double = 0
    var crossed: [Int: Set<Int>] = [:]
    var busy = false
    var message: String?
    /// Set when the sitting is over: the attempt to review.
    var finished: String?

    var tutor: Bool { mode == "tutor" }
    var current: PItem? { items.indices.contains(index) ? items[index] : nil }
    var answeredCount: Int { items.filter { $0.answer != nil }.count }

    private var shownAt = Date.now
    private var peeks: [Int: Peek] = [:]
    private var peeking: Set<Int> = []
    private var clock: Task<Void, Never>?

    init(id: String) { self.id = id }

    func load() async {
        loading = true; error = nil
        do {
            guard let s = try await api.attempt(id) else { finished = id; return }
            title = s.title; mode = s.mode; deadlineAt = s.deadlineAt
            offset = (s.now ?? Date.now.timeIntervalSince1970 * 1000) - Date.now.timeIntervalSince1970 * 1000
            items = s.items.map { PItem(idx: $0.idx, q: $0.q, answer: $0.answer, flagged: $0.flagged ?? false, checked: $0.checked ?? false, bookmarked: $0.bookmarked ?? false, seconds: $0.seconds ?? 0, reveal: $0.reveal, stats: $0.stats) }
            index = max(0, items.firstIndex { tutor ? !$0.checked : $0.answer == nil } ?? 0)
            loading = false
            shownAt = .now
            startClock()
            prefetch()
        } catch {
            loading = false
            self.error = error.localizedDescription
        }
    }

    /// Seconds left by the server's clock; nil when there is no clock.
    func secondsLeft() -> Int? {
        guard let deadlineAt else { return nil }
        return max(0, Int((deadlineAt - (Date.now.timeIntervalSince1970 * 1000 + offset)) / 1000))
    }

    private func startClock() {
        guard deadlineAt != nil else { return }
        clock?.cancel()
        clock = Task { [weak self] in
            while !Task.isCancelled {
                if (self?.secondsLeft() ?? 1) <= 0 { await self?.submit(force: true); return }
                try? await Task.sleep(for: .seconds(1))
            }
        }
    }

    /// Adds the time spent on the question on screen to it, while it is still open.
    private func tally() {
        let spent = Int(Date.now.timeIntervalSince(shownAt))
        shownAt = .now
        guard spent > 0, items.indices.contains(index) else { return }
        if tutor && items[index].checked { return }
        items[index].seconds = min(3600, items[index].seconds + spent)
    }

    func go(_ i: Int) {
        guard items.indices.contains(i) else { return }
        tally()
        index = i
        message = nil
        prefetch()
    }

    func next() { go(index + 1) }
    func prev() { go(index - 1) }

    /// Reads ahead the key for the practice question on screen and the next one. Failures are quiet.
    private func prefetch() {
        guard tutor else { return }
        for i in [index, index + 1] where items.indices.contains(i) {
            let item = items[i]
            guard !item.checked, peeks[item.idx] == nil, !peeking.contains(item.idx) else { continue }
            peeking.insert(item.idx)
            Task {
                if let p = try? await api.peek(id: id, idx: item.idx) { peeks[item.idx] = p }
                peeking.remove(item.idx)
            }
        }
    }

    func choose(_ option: Int) {
        guard items.indices.contains(index) else { return }
        if tutor {
            if !items[index].checked { items[index].picked = option }
        } else {
            tally()
            items[index].answer = option
            save(items[index])
        }
    }

    func cross(_ option: Int) {
        guard let cur = current else { return }
        var s = crossed[cur.idx] ?? []
        if s.contains(option) { s.remove(option) } else { s.insert(option) }
        crossed[cur.idx] = s
    }

    private func save(_ item: PItem) {
        Task { try? await api.answer(id: id, idx: item.idx, answer: item.answer, flagged: item.flagged, seconds: item.seconds) }
    }

    /// Practice: lock the answer in and show the explanation.
    func check() {
        guard let cur = current, let pick = cur.picked, !cur.checked, !busy else { return }
        tally()
        let i = index
        let seconds = items[i].seconds
        if let ahead = peeks[cur.idx] {
            // Show the result now and lock the answer in behind it. If that fails, the answer is unlocked again.
            items[i].answer = pick; items[i].checked = true; items[i].reveal = ahead.reveal; items[i].stats = ahead.stats; items[i].picked = nil
            Task {
                do {
                    let saved = try await api.checkQuiet(id: id, idx: cur.idx, answer: pick, seconds: seconds)
                    if saved != pick { items[i].answer = saved }
                } catch let e as APIError {
                    if e.code == "time_up" || e.code == "finished" { await finishNow(); return }
                    if e.code != "locked" {
                        items[i].answer = nil; items[i].checked = false; items[i].reveal = nil; items[i].stats = nil; items[i].picked = pick
                        message = e.message
                    }
                } catch {}
            }
            return
        }
        busy = true; message = nil
        Task {
            defer { busy = false }
            do {
                let r = try await api.check(id: id, idx: cur.idx, answer: pick, seconds: seconds)
                items[i].answer = r.answer; items[i].checked = true; items[i].reveal = r.reveal; items[i].stats = r.stats; items[i].picked = nil
            } catch let e as APIError {
                if e.code == "time_up" || e.code == "finished" { await finishNow(); return }
                message = e.message
            } catch {}
        }
    }

    func flag() {
        guard items.indices.contains(index) else { return }
        items[index].flagged.toggle()
        if !tutor { save(items[index]) }
    }

    func bookmark() {
        guard items.indices.contains(index) else { return }
        items[index].bookmarked.toggle()
        let q = items[index].q.id, on = items[index].bookmarked
        Task { try? await api.bookmark(q, on: on) }
    }

    func report(_ reason: String, _ details: String) {
        guard let cur = current else { return }
        Task {
            try? await api.report(cur.q.id, reason: reason, details: details)
            message = "Thanks. Our reviewers will look at it."
        }
    }

    /// Submit the test, or end the practice set.
    func submit(force: Bool = false) async {
        if busy && !force { return }
        tally()
        busy = true; message = nil
        await finishNow()
    }

    private func finishNow() async {
        do {
            let r = try await api.finish(id)
            clock?.cancel()
            finished = r.id
        } catch let e as APIError {
            if e.code == "time_up" || e.code == "finished" { clock?.cancel(); finished = id } else { message = e.message }
        } catch {}
        busy = false
    }

    func stop() { clock?.cancel() }
}
