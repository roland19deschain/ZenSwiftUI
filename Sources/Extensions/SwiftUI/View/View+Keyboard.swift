#if os(iOS)
import SwiftUI
import UIKit

public extension View {
	
	/// Dismisses the keyboard by asking the current first responder to resign.
	///
	/// The `resignFirstResponder` action is sent through the UIKit responder chain, so whichever view
	/// holds the input focus releases it and the keyboard hides.
	///
	/// ```swift
	/// Button("Done") {
	/// 	hideKeyboard()
	/// }
	/// ```
	func hideKeyboard() {
		UIApplication.shared.sendAction(
			#selector(UIResponder.resignFirstResponder),
			to: nil,
			from: nil,
			for: nil
		)
	}
	
}
#endif
