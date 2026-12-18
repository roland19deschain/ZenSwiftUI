import SwiftUI

// MARK: - Conditionally apply modifier

public extension View {
	
	/// Applies the given transform if the given condition evaluates to `true`.
	///
	/// ```swift
	/// Text("Title")
	/// 	.if(isHighlighted) { $0.foregroundStyle(.red) }
	/// ```
	///
	/// - Parameters:
	///   - condition: The condition to evaluate.
	///   - transform: The transform to apply to the view.
	/// - Returns: The transformed view if the condition is `true`, otherwise the original view.
	@ViewBuilder func `if`<Content: View>(
		_ condition: Bool,
		transform: (Self) -> Content
	) -> some View {
		if condition {
			transform(self)
		} else {
			self
		}
	}
	
	/// Applies one of the given transforms depending on the given condition.
	///
	/// ```swift
	/// Text("Title")
	/// 	.if(isCompact) { $0.font(.body) } else: { $0.font(.title) }
	/// ```
	///
	/// - Parameters:
	///   - condition: The condition to evaluate.
	///   - trueTransform: The transform to apply to the view if the condition is `true`.
	///   - falseTransform: The transform to apply to the view if the condition is `false`.
	/// - Returns: The view transformed depending on the condition.
	@ViewBuilder func `if`<Content: View>(
		_ condition: Bool,
		trueTransform: (Self) -> Content,
		else falseTransform: (Self) -> Content
	) -> some View {
		if condition {
			trueTransform(self)
		} else {
			falseTransform(self)
		}
	}
	
}
