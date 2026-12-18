#if os(iOS)
import SwiftUI

/// Disables the idle timer of the application while the view is visible.
struct ScreenIdleTimerViewModifier: ViewModifier, Sendable, Equatable {
	
	// MARK: - Stored Properties / Values
	
	/// Whether the idle timer is disabled.
	let isDisabled: Bool
	
	// MARK: - ViewModifier
	
	func body(content: Content) -> some View {
		content
			.onAppear {
				set(isDisabled: isDisabled)
			}.onChange(of: isDisabled) { _, newValue in
				set(isDisabled: newValue)
			}.onDisappear {
				set(isDisabled: false)
			}
	}
	
}

// MARK: - Controls

private extension ScreenIdleTimerViewModifier {
	
	/// Sets the `isIdleTimerDisabled` property of the application.
	func set(isDisabled: Bool) {
		DispatchQueue.main.async {
			UIApplication.shared.isIdleTimerDisabled = isDisabled
		}
	}
	
}

// MARK: - View / Application Idle Timer Disabled

public extension View {
	
	/// Prevents the screen from dimming and locking while the view is visible.
	///
	/// The idle timer of the application is disabled when the view appears or the value becomes `true`,
	/// and enabled again when the value becomes `false` or the view disappears.
	///
	/// ```swift
	/// VideoPlayer(player: player)
	/// 	.applicationIdleTimerDisabled(isPlaying)
	/// ```
	///
	/// - Parameter isDisabled: Whether the idle timer is disabled while the view is visible.
	/// - Returns: The view that controls the idle timer.
	/// - Important: The idle timer is a property of the whole application, so the last view
	///   that changes it wins.
	func applicationIdleTimerDisabled(_ isDisabled: Bool) -> some View {
		modifier(ScreenIdleTimerViewModifier(isDisabled: isDisabled))
	}
	
}
#endif
