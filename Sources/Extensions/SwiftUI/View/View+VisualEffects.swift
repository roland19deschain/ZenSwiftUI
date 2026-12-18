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
			let positiveOffset: CGFloat = max(
				0,
				geometry.frame(in: .scrollView).minY
			)
			let newHeight: CGFloat = geometry.size.height + positiveOffset
			let scaleFactor: CGFloat = newHeight / geometry.size.height
			return effect.scaleEffect(
				x: scaleFactor,
				y: scaleFactor,
				anchor: .bottom
			)
		}
	}
	
}
