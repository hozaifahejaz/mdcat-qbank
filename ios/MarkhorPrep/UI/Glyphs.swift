import SwiftUI

/// Line icons on a 24-unit grid: the same strokes as the app design and the website's subject marks. The path data is
/// SVG, read by the small parser below (M L H V C S Q A Z, absolute and relative).
enum Glyph: String {
    case dna = "M7 3c0 6 10 6 10 12s-10 3-10 6M17 3c0 6-10 6-10 12s10 3 10 6M8.5 6h7M8.5 18h7M10 9.5h4"
    case flask = "M9 3h6M10 3v6l-5 9a2 2 0 0 0 1.8 3h10.4A2 2 0 0 0 19 18l-5-9V3M7.5 14h9"
    case atom = "M12 3c-2.5 0-4 4-4 9s1.5 9 4 9 4-4 4-9-1.5-9-4-9zM4.2 7.5c-1.2 2.2 1.6 5.6 6.1 8.2s8.8 3.2 10-1M19.8 7.5c-1.2-2.2-5.5-1.6-10 1s-7.3 6-6.1 8.2"
    case book = "M5 4.5A1.5 1.5 0 0 1 6.5 3H19v15H6.5A1.5 1.5 0 0 0 5 19.5zM5 19.5A1.5 1.5 0 0 0 6.5 21H19M9 7h6"
    case bulb = "M9 18h6M10 21h4M12 3a6 6 0 0 0-3.5 10.9c.6.5 1 1.2 1 2.1h5c0-.9.4-1.6 1-2.1A6 6 0 0 0 12 3z"
    case sigma = "M17 5H7l6 7-6 7h10"
    case home = "M4 10.5L12 4l8 6.5V20h-5v-6h-6v6H4z"
    case practice = "M12 3l9 5-9 5-9-5zM3 13l9 5 9-5"
    case mocks = "M5 13a7 7 0 1 0 14 0a7 7 0 1 0-14 0M12 13V9.5M10 3h4"
    case retry = "M4 12a8 8 0 1 0 2.5-5.8M4 4v4.5h4.5"
    case back = "M19 12H5M11 6l-6 6 6 6"
    case close = "M6 6l12 12M18 6L6 18"
    case flag = "M6 21V4M6 4h10l-2 4 2 4H6"
    case chevron = "M9 6l6 6-6 6"
    case tick = "M5 12.5l4.5 4.5L19 7.5"
    case grid = "M4 4h6v6H4zM14 4h6v6h-6zM4 14h6v6H4zM14 14h6v6h-6z"
    case bookmark = "M6 3h12v18l-6-4-6 4z"
    case textSize = "M4 7V5h10v2M9 5v14M7 19h4M14 12v-1h6v1M17 11v8M16 19h2"

    static func forSubject(_ name: String) -> Glyph {
        let n = name.lowercased()
        if n.hasPrefix("bio") { return .dna }
        if n.hasPrefix("chem") { return .flask }
        if n.hasPrefix("phys") { return .atom }
        if n.hasPrefix("eng") { return .book }
        if n.hasPrefix("math") { return .sigma }
        return .bulb
    }
}

struct GlyphShape: Shape {
    let glyph: Glyph
    func path(in rect: CGRect) -> Path {
        let s = min(rect.width, rect.height) / 24
        return SVGPath.parse(glyph.rawValue).applying(CGAffineTransform(scaleX: s, y: s).translatedBy(x: rect.minX / s, y: rect.minY / s))
    }
}

/// A line icon in the current foreground colour.
struct Icon: View {
    let glyph: Glyph
    var size: CGFloat = 22
    var weight: CGFloat = 1.9
    var filled = false

    var body: some View {
        Group {
            if filled { GlyphShape(glyph: glyph).fill() } else {
                GlyphShape(glyph: glyph).stroke(style: StrokeStyle(lineWidth: weight * size / 24, lineCap: .round, lineJoin: .round))
            }
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}

/// A subject's mark: its line icon in white on a tile of the subject's colour.
struct SubjectTile: View {
    let subject: String
    var size: CGFloat = 40
    var body: some View {
        RoundedRectangle(cornerRadius: size * 0.3, style: .continuous)
            .fill(Theme.subject(subject))
            .frame(width: size, height: size)
            .overlay(Icon(glyph: .forSubject(subject), size: size / 2).foregroundStyle(.white))
    }
}

enum SVGPath {
    private static var cache: [String: Path] = [:]

    static func parse(_ d: String) -> Path {
        if let p = cache[d] { return p }
        var p = Path()
        var tokens = Tokens(d)
        var cmd: Character = "M"
        var cur = CGPoint.zero, start = CGPoint.zero, lastCtrl: CGPoint? = nil
        while let next = tokens.next() {
            if case .command(let c) = next { cmd = c } else { tokens.pushBack(next) }
            let rel = cmd.isLowercase
            func pt() -> CGPoint {
                let x = tokens.number(), y = tokens.number()
                return rel ? CGPoint(x: cur.x + x, y: cur.y + y) : CGPoint(x: x, y: y)
            }
            switch Character(cmd.uppercased()) {
            case "M":
                cur = pt(); start = cur; p.move(to: cur)
                cmd = rel ? "l" : "L" // further pairs are lines
                lastCtrl = nil
            case "L": cur = pt(); p.addLine(to: cur); lastCtrl = nil
            case "H": let x = tokens.number(); cur = CGPoint(x: rel ? cur.x + x : x, y: cur.y); p.addLine(to: cur); lastCtrl = nil
            case "V": let y = tokens.number(); cur = CGPoint(x: cur.x, y: rel ? cur.y + y : y); p.addLine(to: cur); lastCtrl = nil
            case "C":
                let c1 = pt(), c2 = pt(), e = pt()
                p.addCurve(to: e, control1: c1, control2: c2); lastCtrl = c2; cur = e
            case "S":
                let c1 = lastCtrl.map { CGPoint(x: 2 * cur.x - $0.x, y: 2 * cur.y - $0.y) } ?? cur
                let c2 = pt(), e = pt()
                p.addCurve(to: e, control1: c1, control2: c2); lastCtrl = c2; cur = e
            case "Q":
                let c = pt(), e = pt()
                p.addQuadCurve(to: e, control: c); lastCtrl = nil; cur = e
            case "A":
                let rx = tokens.number(), ry = tokens.number(), rot = tokens.number()
                let large = tokens.number() != 0, sweep = tokens.number() != 0
                let e = pt()
                arc(&p, from: cur, to: e, rx: rx, ry: ry, rotation: rot, large: large, sweep: sweep)
                cur = e; lastCtrl = nil
            case "Z":
                p.closeSubpath(); cur = start; lastCtrl = nil
            default:
                cache[d] = p
                return p
            }
        }
        cache[d] = p
        return p
    }

    /// An SVG elliptical arc as cubic curves (the endpoint-to-centre conversion from the SVG spec).
    private static func arc(_ p: inout Path, from a: CGPoint, to b: CGPoint, rx rx0: CGFloat, ry ry0: CGFloat, rotation: CGFloat, large: Bool, sweep: Bool) {
        if a == b { return }
        var rx = abs(rx0), ry = abs(ry0)
        if rx == 0 || ry == 0 { p.addLine(to: b); return }
        let phi = rotation * .pi / 180, cosP = cos(phi), sinP = sin(phi)
        let dx = (a.x - b.x) / 2, dy = (a.y - b.y) / 2
        let x1 = cosP * dx + sinP * dy, y1 = -sinP * dx + cosP * dy
        let lambda = (x1 * x1) / (rx * rx) + (y1 * y1) / (ry * ry)
        if lambda > 1 { rx *= sqrt(lambda); ry *= sqrt(lambda) }
        let num = rx * rx * ry * ry - rx * rx * y1 * y1 - ry * ry * x1 * x1
        let den = rx * rx * y1 * y1 + ry * ry * x1 * x1
        var coef = sqrt(max(0, num / den))
        if large == sweep { coef = -coef }
        let cx1 = coef * rx * y1 / ry, cy1 = -coef * ry * x1 / rx
        let cx = cosP * cx1 - sinP * cy1 + (a.x + b.x) / 2
        let cy = sinP * cx1 + cosP * cy1 + (a.y + b.y) / 2
        func angle(_ ux: CGFloat, _ uy: CGFloat, _ vx: CGFloat, _ vy: CGFloat) -> CGFloat {
            let s: CGFloat = (ux * vy - uy * vx) < 0 ? -1 : 1
            let d = (ux * vx + uy * vy) / (sqrt(ux * ux + uy * uy) * sqrt(vx * vx + vy * vy))
            return s * acos(min(1, max(-1, d)))
        }
        let t1 = angle(1, 0, (x1 - cx1) / rx, (y1 - cy1) / ry)
        var dt = angle((x1 - cx1) / rx, (y1 - cy1) / ry, (-x1 - cx1) / rx, (-y1 - cy1) / ry)
        if !sweep && dt > 0 { dt -= 2 * .pi } else if sweep && dt < 0 { dt += 2 * .pi }
        let segs = max(1, Int(ceil(abs(dt) / (.pi / 2))))
        let step = dt / CGFloat(segs)
        let k = 4 / 3 * tan(step / 4)
        var t = t1
        func point(_ t: CGFloat) -> CGPoint {
            CGPoint(x: cx + rx * cos(t) * cosP - ry * sin(t) * sinP, y: cy + rx * cos(t) * sinP + ry * sin(t) * cosP)
        }
        func deriv(_ t: CGFloat) -> CGPoint {
            CGPoint(x: -rx * sin(t) * cosP - ry * cos(t) * sinP, y: -rx * sin(t) * sinP + ry * cos(t) * cosP)
        }
        for _ in 0..<segs {
            let p0 = point(t), p3 = point(t + step), d0 = deriv(t), d3 = deriv(t + step)
            p.addCurve(to: p3, control1: CGPoint(x: p0.x + k * d0.x, y: p0.y + k * d0.y), control2: CGPoint(x: p3.x - k * d3.x, y: p3.y - k * d3.y))
            t += step
        }
    }

    private enum Token { case command(Character), number(CGFloat) }

    private struct Tokens {
        let s: [Character]
        var i = 0
        var pending: Token?
        init(_ d: String) { s = Array(d) }

        mutating func pushBack(_ t: Token) { pending = t }

        mutating func next() -> Token? {
            if let p = pending { pending = nil; return p }
            while i < s.count, s[i] == " " || s[i] == "," || s[i] == "\n" { i += 1 }
            guard i < s.count else { return nil }
            let c = s[i]
            if c.isLetter && c != "e" && c != "E" { i += 1; return .command(c) }
            return .number(readNumber())
        }

        mutating func number() -> CGFloat {
            if case .number(let n)? = next() { return n }
            return 0
        }

        /// Reads one number, allowing SVG's packed forms: "-1.5-2", ".5.5", "1e-3".
        private mutating func readNumber() -> CGFloat {
            var str = ""
            var dot = false
            if i < s.count, s[i] == "-" || s[i] == "+" { str.append(s[i]); i += 1 }
            while i < s.count {
                let c = s[i]
                if c.isNumber { str.append(c) }
                else if c == "." { if dot { break }; dot = true; str.append(c) }
                else if c == "e" || c == "E" {
                    str.append(c); i += 1
                    if i < s.count, s[i] == "-" || s[i] == "+" { str.append(s[i]); i += 1 }
                    continue
                } else { break }
                i += 1
            }
            return CGFloat(Double(str) ?? 0)
        }
    }
}
