import SwiftUI

public extension View {
	
	/// The view that stretches from its bottom edge when a scroll view is pulled down beyond its top.
	///
	/// Use it for a header image at the top of a scroll view.
	///
	/// ```swift
	/// ScrollView {
	/// 	Image(.header)
	/// 		.resizable()
	/// 		.scaledToFill()
	/// 		.stretchy
	/// }
	/// ```
	var stretchy: some View {
		visualEffect { effect, geometry in
			let scaleFactor = StretchyScale().factor(
				height: geometry.size.height,
				minY: geometry.frame(in: .scrollView).minY
			)
			return effect.scaleEffect(
				x: scaleFactor,
				y: scaleFactor,
				anchor: .bottom
			)
		}
	}
	
}

// MARK: - StretchyScale

/// Calculates the scale of a stretchy view.
struct StretchyScale: Sendable, Equatable {
	
	/// Returns the scale that stretches the view by the distance its top is pulled below the top of the scroll view.
	///
	/// - Parameters:
	///   - height: The height of the view.
	///   - minY: The position of the top of the view in the coordinate space of the scroll view.
	/// - Returns: The scale factor, at least `1`; `1` for a view without height.
	func factor(
		height: CGFloat,
		minY: CGFloat
	) -> CGFloat {
		guard height > 0 else {
			return 1
		}
		let positiveOffset: CGFloat = max(0, minY)
		return (height + positiveOffset) / height
	}
	
}
