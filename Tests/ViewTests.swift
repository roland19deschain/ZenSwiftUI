import XCTest
import SwiftUI
@testable import ZenSwiftUI
#if os(iOS)
import ZenUIKit
#endif

@MainActor final class ViewTests: XCTestCase {
	
	// MARK: - LazyView
	
	func testLazyViewBuildsContentOnlyInBody() {
		var builds = 0
		func makeText() -> Text {
			builds += 1
			return Text("Content")
		}
		let view = LazyView(makeText())
		XCTAssertEqual(builds, 0)
		_ = view.body
		XCTAssertEqual(builds, 1)
	}
	
	// MARK: - Secure
	
	#if os(iOS)
	/// A window without a scene is deprecated, but a test without a host application has no scenes.
	@available(iOS, deprecated: 26.0, message: "Uses a window without a scene")
	func testSecureEmbedsContentInSecureView() {
		let window = UIWindow()
		window.frame = CGRect(x: 0, y: 0, width: 320, height: 480)
		let controller = UIHostingController(rootView: Text("Secret").secure())
		window.rootViewController = controller
		window.isHidden = false
		controller.view.layoutIfNeeded()
		XCTAssertTrue(containsSecureView(controller.view))
	}
	
	private func containsSecureView(_ view: UIView) -> Bool {
		view is SecureView || view.subviews.contains { containsSecureView($0) }
	}
	#endif
	
}
