import SwiftUI

public extension Color {
	
	/// Creates a color from a hexadecimal RGB value.
	///
	/// ```swift
	/// Color(hex: 0xFF8800) // orange
	/// Color(hex: 0x000000, opacity: 0.5) // semi-transparent black
	/// ```
	///
	/// - Parameters:
	///   - hex: The color as `0xRRGGBB`.
	///   - opacity: The opacity, from `0` to `1`.
	///   - colorSpace: The color space of the components.
	init(
		hex: UInt,
		opacity: Double = 1,
		colorSpace: RGBColorSpace = .sRGB
	) {
		let red: UInt = (hex >> 16) & 0xFF
		let green: UInt = (hex >> 8) & 0xFF
		let blue: UInt = hex & 0xFF
		self.init(
			colorSpace,
			red: Double(red) / 255,
			green: Double(green) / 255,
			blue: Double(blue) / 255,
			opacity: opacity
		)
	}
	
	/// Creates a color from a hexadecimal string.
	///
	/// Leading and trailing characters that are not letters or digits, such as `#`, are ignored.
	/// The supported formats are `RGB`, `RRGGBB` and `AARRGGBB` (the alpha component comes first).
	/// A string of another length or with characters that are not hexadecimal digits produces a transparent color.
	///
	/// ```swift
	/// Color(hex: "#F80") // orange
	/// Color(hex: "80FF8800") // semi-transparent orange
	/// ```
	///
	/// - Parameters:
	///   - hex: The hexadecimal string.
	///   - colorSpace: The color space of the components.
	init(
		hex: String,
		colorSpace: RGBColorSpace = .sRGB
	) {
		let hex: String = hex.trimmingCharacters(in: .alphanumerics.inverted)
		let int: UInt64? = UInt64(hex, radix: 16)
		let a, r, g, b: UInt64
		switch (hex.count, int) {
		case (3, let int?): // RGB (12-bit)
			(a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
		case (6, let int?): // RGB (24-bit)
			(a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
		case (8, let int?): // ARGB (32-bit)
			(a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
		default:
			(a, r, g, b) = (0, 0, 0, 0)
		}
		self.init(
			colorSpace,
			red: Double(r) / 255,
			green: Double(g) / 255,
			blue: Double(b) / 255,
			opacity: Double(a) / 255
		)
	}
	
}
