#if os(iOS)
import SwiftUI

public extension View {
	
	/// A Boolean value indicating whether the app runs with the iPad interface idiom.
	var isPad: Bool {
		UIDevice.current.userInterfaceIdiom == .pad
	}
	
	/// A Boolean value indicating whether the app runs with the iPhone interface idiom.
	var isPhone: Bool {
		UIDevice.current.userInterfaceIdiom == .phone
	}
	
	/// A Boolean value indicating whether the app runs with the Apple TV interface idiom.
	var isTV: Bool {
		UIDevice.current.userInterfaceIdiom == .tv
	}
	
	/// A Boolean value indicating whether the app runs with the Mac interface idiom (Mac Catalyst).
	var isMac: Bool {
		UIDevice.current.userInterfaceIdiom == .mac
	}
	
	/// A Boolean value indicating whether the app runs with the CarPlay interface idiom.
	var isCarPlay: Bool {
		UIDevice.current.userInterfaceIdiom == .carPlay
	}
	
	/// A Boolean value indicating whether the device is in a portrait orientation.
	var isPortrait: Bool {
		UIDevice.current.orientation.isPortrait
	}
	
	/// A Boolean value indicating whether the device is in a landscape orientation.
	var isLandscape: Bool {
		UIDevice.current.orientation.isLandscape
	}
	
}
#endif
