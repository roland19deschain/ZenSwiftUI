#if os(iOS)
import SwiftUI
import UIKit

/// The system share sheet (`UIActivityViewController`) for SwiftUI.
///
/// ```swift
/// .sheet(isPresented: $isSharing) {
/// 	ShareSheet(items: [url])
/// }
/// ```
public struct ShareSheet {
	
	// MARK: - Stored Propertes
	
	/// The items to share.
	let items: [Any]
	
	// MARK: - Life Cycle
	
	/// Creates a share sheet for the given items.
	///
	/// - Parameter items: The items to share, such as strings, URLs and images.
	public init(items: [Any]) {
		self.items = items
	}
	
}

// MARK: - UIViewControllerRepresentable

extension ShareSheet: UIViewControllerRepresentable {
	
	public func makeUIViewController(context: Context) -> UIActivityViewController {
		UIActivityViewController(
			activityItems: items,
			applicationActivities: nil
		)
	}
	
	public func updateUIViewController(
		_ uiViewController: UIActivityViewController,
		context: Context
	) {}
	
}
#endif
