#if !os(macOS)
import SwiftUI

/// A stack that arranges its content vertically in a compact horizontal size class and horizontally otherwise.
///
/// ```swift
/// AdaptableVHStack {
/// 	Avatar()
/// 	Details()
/// }
/// ```
public struct AdaptableVHStack<Content: View>: View {
	
	// MARK: - Stored Properties
	
	@Environment(\.horizontalSizeClass) private var horizontalSizeClass
	private let content: () -> Content
	
	// MARK: - Life Cycle
	
	/// Creates a stack with the given content.
	///
	/// - Parameter content: The views of the stack.
	public init(@ViewBuilder content: @escaping () -> Content) {
		self.content = content
	}
	
	// MARK: - View
	
	public var body: some View {
		if horizontalSizeClass == .compact {
			VStack(content: content)
		} else {
			HStack(content: content)
		}
	}
	
}
#endif
