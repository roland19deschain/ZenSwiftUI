import SwiftUI

public extension Color {
	
	/// A new opaque color with random red, green and blue components.
	static var opaqueRandom: Self {
		Color(
			red: .random(in: 0...1),
			green: .random(in: 0...1),
			blue: .random(in: 0...1),
			opacity: 1
		)
	}
	
	/// A new color with random red, green, blue and opacity components.
	static var transparentRandom: Self {
		Color(
			red: .random(in: 0...1),
			green: .random(in: 0...1),
			blue: .random(in: 0...1),
			opacity: .random(in: 0...1)
		)
	}
	
}
