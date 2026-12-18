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
	
	public func makeCoordinator() -> Coordinator {
		Coordinator(content: content)
	}
	
	public func makeUIView(context: Context) -> UIView {
		let hostedView: UIView = context.coordinator.hostingController.view
		hostedView.backgroundColor = .clear
		hostedView.isOpaque = false
		// The protection relies on a private view hierarchy: if it is unavailable, the content is shown unprotected.
		return SecureView(hostedView) ?? hostedView
	}
	
	public func updateUIView(_ uiView: UIView, context: Context) {
		context.coordinator.hostingController.rootView = content
	}
	
}

// MARK: - Coordinator

public extension SecureViewWrapper {
	
	/// Keeps the hosting controller of the protected content, so that the content is updated.
	@MainActor final class Coordinator {
		
		// MARK: - Stored Properties
		
		/// The hosting controller of the protected content.
		let hostingController: UIHostingController<Content>
		
		// MARK: - Life Cycle
		
		/// Creates a coordinator that hosts the given content.
		init(content: Content) {
			hostingController = UIHostingController(rootView: content)
		}
		
	}
	
}

// MARK: - Convenience

public extension View {
	
	/// Hides the view from screenshots and screen recordings: it is visible on the screen,
	/// but blank in the captured images.
	///
	/// The protected content is updated together with the view. If the protection is unavailable,
	/// the content is shown unprotected.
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
