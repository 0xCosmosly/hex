import CoreGraphics

/// Settings › Keyboard › Number row's band, above row 1 on an iPhone (`KeyboardMetrics.numberRowHeight`).
extension KeyboardLayout {
    /// `KeyboardKey.row` for the band's keys (row 1 is 0, the strip's Hex key -1).
    static let numberRowIndex = -2
    static let numberRowDigits = "1234567890".map(String.init)

    /// Whether this layout has the band: its switch is on and this is an iPhone. Every page
    /// draws keys in it, so the keyboard keeps its height from page to page.
    static func drawsNumberRow(_ metrics: KeyboardMetrics) -> Bool {
        metrics.numberRowHeight > 0
    }

    static let commonSymbolsKeyLabel = "#+="
    static let moreSymbolsKeyLabel = "~<>"

    /// The switch to the first symbol page from letters or from the second page.
    static func firstSymbolsKeyLabel(numberRow: Bool) -> String {
        numberRow ? commonSymbolsKeyLabel : "123"
    }

    static func secondSymbolsKeyLabel(numberRow: Bool) -> String {
        numberRow ? moreSymbolsKeyLabel : commonSymbolsKeyLabel
    }

    /// The legacy #+= page's first row, promoted to the first symbol page unchanged
    /// when digits already have a row of their own.
    static let firstSymbolsRow = ["[", "]", "{", "}", "#", "%", "^", "*", "+", "="]
    /// The second symbol page's freed row. Its familiar row below is unchanged.
    static let extendedSymbolsRow = ["−", "×", "÷", "≠", "≤", "≥", "°", "©", "®", "™"]
}
