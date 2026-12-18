#if os(iOS)
import SwiftUI

public extension View {
	
	/// Calls the action whenever the orientation of the device changes.
	///
	/// ```swift
	/// content
	/// 	.onRotate { orientation in
	/// 		isLandscape = orientation.isLandscape
	/// 	}
	/// ```
	///
	/// - Parameter action: The action called with the new orientation of the device.
	/// - Returns: The view that observes the orientation of the device.
	func onRotate(
		_ action: @escaping (UIDeviceOrientation) -> Void
	) -> some View {
		modifier(
			DeviceRotationViewModifier(action: action)
		)
	}
	
}

// MARK: - ViewModifier

/// Calls an action whenever the orientation of the device changes.
struct DeviceRotationViewModifier: ViewModifier {
	
	// MARK: - Stored Properties / Closures
	
	/// The action called with the new orientation of the device.
	let action: (UIDeviceOrientation) -> Void
	
	// MARK: - ViewModifier
	
	func body(content: Content) -> some View {
		content.onReceive(
			NotificationCenter.default.publisher(
				for: UIDevice.orientationDidChangeNotification
			)
		) { _ in
			action(UIDevice.current.orientation)
		}
	}
	
}
#endif
