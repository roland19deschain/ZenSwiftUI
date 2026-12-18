import SwiftUI

/// A view that builds its content only when its body is evaluated.
///
/// Use it to defer the creation of a destination view, for example in a `NavigationLink`.
///
/// ```swift
/// NavigationLink("Details") {
/// 	LazyView(DetailsView(model: model))
/// }
/// ```
public struct LazyView<Content: View>: View {
	
	// MARK: - Stored Properties
	
	/// The closure that builds the content.
	public let build: () -> Content
	
	// MARK: - Life Cycle
	
	/// Creates a view that builds the given content lazily.
	///
	/// - Parameter build: The expression that builds the content.
	public init(_ build: @autoclosure @escaping () -> Content) {
		self.build = build
	}
	
	// MARK: - View
	
	public var body: Content {
		build()
	}
	
}
