import XCTest
import SwiftUI
@testable import ZenSwiftUI

final class ColorTests: XCTestCase {
	
	// MARK: - Hex
	
	func testHexInteger() {
		assertColor(Color(hex: 0xFF8800), red: 255, green: 0x88, blue: 0, alpha: 255)
		assertColor(Color(hex: 0x000000, opacity: 0.5), red: 0, green: 0, blue: 0, alpha: 127.5)
	}
	
	func testHexString() {
		assertColor(Color(hex: "#F80"), red: 255, green: 0x88, blue: 0, alpha: 255)
		assertColor(Color(hex: "FF8800"), red: 255, green: 0x88, blue: 0, alpha: 255)
		assertColor(Color(hex: "#80FF8800"), red: 255, green: 0x88, blue: 0, alpha: 0x80)
	}
	
	func testInvalidHexStringIsTransparent() {
		// The scanner used to stop at the first invalid character ("FFGG00" was blue),
		// and a string of another length produced an almost transparent dark color.
		assertColor(Color(hex: "FFGG00"), red: 0, green: 0, blue: 0, alpha: 0)
		assertColor(Color(hex: "12345"), red: 0, green: 0, blue: 0, alpha: 0)
		assertColor(Color(hex: ""), red: 0, green: 0, blue: 0, alpha: 0)
	}
	
	// MARK: - Random
	
	func testRandomColors() {
		let opaque = Color.opaqueRandom.resolve(in: EnvironmentValues())
		XCTAssertEqual(opaque.opacity, 1)
		let transparent = Color.transparentRandom.resolve(in: EnvironmentValues())
		XCTAssertTrue((0...1).contains(transparent.opacity))
	}
	
	// MARK: - Helpers
	
	/// Asserts the sRGB components of the color, given in the `0...255` range.
	func assertColor(
		_ color: Color,
		red: Float,
		green: Float,
		blue: Float,
		alpha: Float,
		file: StaticString = #filePath,
		line: UInt = #line
	) {
		let resolved = color.resolve(in: EnvironmentValues())
		XCTAssertEqual(resolved.red * 255, red, accuracy: 0.5, file: file, line: line)
		XCTAssertEqual(resolved.green * 255, green, accuracy: 0.5, file: file, line: line)
		XCTAssertEqual(resolved.blue * 255, blue, accuracy: 0.5, file: file, line: line)
		XCTAssertEqual(resolved.opacity * 255, alpha, accuracy: 0.5, file: file, line: line)
	}
	
}
