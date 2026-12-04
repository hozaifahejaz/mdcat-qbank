import SwiftUI

/// The coded watermark, ported from lib/watermark.ts (and the Android app's core/watermark): the account's 8-character
/// short ID written as a 10 × 10 grid that repeats across the screen. Row 0 and column 0 are a fixed sync pattern; the
/// other 81 cells hold the 32-bit ID twice and a CRC-16/CCITT checksum, with one spare. Must match the website cell for
/// cell so screenshots can be read the same way.
enum Watermark {
    static let cell: CGFloat = 16
    static let grid = 10
    private static let syncRow = [1, 1, 1, 0, 1, 0, 0, 1, 1, 0]
    private static let syncCol = [1, 0, 0, 1, 1, 0, 1, 0, 1]

    static func shortId(_ userId: String) -> String {
        let s = String(userId.replacingOccurrences(of: "-", with: "").prefix(8)).uppercased()
        return s.padding(toLength: 8, withPad: "0", startingAt: 0)
    }

    static func crc16(_ bytes: [Int]) -> Int {
        var c = 0xffff
        for b in bytes {
            c ^= b << 8
            for _ in 0..<8 { c = (c & 0x8000) != 0 ? ((c << 1) ^ 0x1021) & 0xffff : (c << 1) & 0xffff }
        }
        return c
    }

    private static func idBytes(_ id: String) -> [Int] {
        let chars = Array(id)
        return [0, 2, 4, 6].map { i in Int(String(chars[i..<min(chars.count, i + 2)]), radix: 16) ?? 0 }
    }

    private static func bits(_ bytes: [Int]) -> [Int] { bytes.flatMap { b in (0..<8).reversed().map { (b >> $0) & 1 } } }

    static func payload(_ id: String) -> [Int] {
        let b = idBytes(id)
        let crc = crc16(b)
        return bits(b) + bits([crc >> 8, crc & 0xff]) + bits(b) + [0]
    }

    /// grid × grid cells, row-major: 1 = shifted block. Takes the short ID.
    static func encode(_ id: String) -> [Int] {
        let data = payload(id)
        var d = 0
        return (0..<(grid * grid)).map { i in
            let r = i / grid, c = i % grid
            if r == 0 { return syncRow[c] }
            if c == 0 { return syncCol[r - 1] }
            defer { d += 1 }
            return data[d]
        }
    }
}

/// Draws the account's grid over the whole screen. It takes no touches. Light: black at 0.6%; dark: white at 1%.
struct WatermarkLayer: View {
    let userId: String
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        let cells = Watermark.encode(Watermark.shortId(userId))
        Canvas { ctx, size in
            let tile = Watermark.cell * CGFloat(Watermark.grid)
            let color: Color = scheme == .dark ? .white.opacity(0.010) : .black.opacity(0.006)
            var path = Path()
            var ty: CGFloat = 0
            while ty < size.height {
                var tx: CGFloat = 0
                while tx < size.width {
                    for (i, on) in cells.enumerated() where on == 1 {
                        path.addRect(CGRect(x: tx + CGFloat(i % Watermark.grid) * Watermark.cell, y: ty + CGFloat(i / Watermark.grid) * Watermark.cell, width: Watermark.cell, height: Watermark.cell))
                    }
                    tx += tile
                }
                ty += tile
            }
            ctx.fill(path, with: .color(color))
        }
        .allowsHitTesting(false)
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

/// Question screens: the watermark on top, and nothing but a plain page while the screen is being recorded or mirrored.
struct Protected: ViewModifier {
    let userId: String?
    @State private var captured = UIScreen.main.isCaptured

    func body(content: Content) -> some View {
        ZStack {
            if captured {
                Theme.bg.ignoresSafeArea()
            } else {
                content
            }
            if let userId { WatermarkLayer(userId: userId) }
        }
        .onReceive(NotificationCenter.default.publisher(for: UIScreen.capturedDidChangeNotification)) { _ in
            captured = UIScreen.main.isCaptured
        }
    }
}

extension View {
    func protected(_ userId: String?) -> some View { modifier(Protected(userId: userId)) }
}
