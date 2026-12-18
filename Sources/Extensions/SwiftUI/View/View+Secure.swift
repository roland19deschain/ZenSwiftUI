#if os(iOS)
import UIKit
import SwiftUI
import ZenUIKit

/// A view that hides its content from screenshots and screen recordings.
///
/// The content is hosted in a `SecureView` of ZenUIKit. Create it with `View.secure()`.
public struct SecureViewWrapper<Content: View> {
	
	// MARK: - Stored Properties
	
	/// The protected content.
	let content: Content
	
	// MARK: - Life Cycle
	
	/// Creates a wrapper of the given content.
	init(@ViewBuilder content: () -> Content) {
		self.content = content()
	}
	
}

// MARK: - UIViewRepresentable

extension SecureViewWrapper: UIViewRepresentable {
	
	public func makeUIView(context: Context) -> UIView {
		let hostingController = UIHostingController(rootView: content)
		guard
			let uiView = hostingController.view,
			let secureView = SecureView(uiView)
		else {
			assertionFailure("Failed to initialize SecureView")
			return UIView()
		}
		uiView.backgroundColor = .clear
		uiView.isOpaque = false
		return secureView
	}
	
	public func updateUIView(_ uiView: UIView, context: Context) {}
	
}

// MARK: - Convenience

public extension View {
	
	/// Hides the view from screenshots and screen recordings: it is visible on the screen,
	/// but blank in the captured images.
	///
	/// ```swift
	/// Text(cardNumber)
	/// 	.secure()
	/// ```
	///
	/// - Returns: The protected view.
	/// - Warning: The protection relies on the private view hierarchy of a secure `UITextField`.
	func secure() -> some View {
		SecureViewWrapper {
			self
		}
	}
	
}
#endif
