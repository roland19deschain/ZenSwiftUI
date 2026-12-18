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
	
	// MARK: - Stretchy
	
	func testStretchyScale() {
		let scale = StretchyScale()
		XCTAssertEqual(scale.factor(height: 100, minY: -50), 1)
		XCTAssertEqual(scale.factor(height: 100, minY: 50), 1.5)
		// A view without height used to get an infinite or NaN scale.
		XCTAssertEqual(scale.factor(height: 0, minY: 20), 1)
		XCTAssertEqual(scale.factor(height: 0, minY: 0), 1)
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
	
	/// A window without a scene is deprecated, but a test without a host application has no scenes.
	@available(iOS, deprecated: 26.0, message: "Uses a window without a scene")
	func testSecureContentIsUpdated() {
		// The hosting controller of the content was not kept and `updateUIView` was empty,
		// so the protected content never changed after it was created.
		let model = ProbeModel()
		let recorder = ProbeRecorder()
		let window = UIWindow()
		window.frame = CGRect(x: 0, y: 0, width: 320, height: 480)
		let controller = UIHostingController(rootView: ProbeRootView(model: model, recorder: recorder))
		window.rootViewController = controller
		window.isHidden = false
		controller.view.layoutIfNeeded()
		XCTAssertEqual(recorder.values.last, 0)
		model.value = 1
		RunLoop.main.run(until: Date().addingTimeInterval(0.2))
		controller.view.layoutIfNeeded()
		RunLoop.main.run(until: Date().addingTimeInterval(0.2))
		XCTAssertEqual(recorder.values.last, 1)
	}
	
	private func containsSecureView(_ view: UIView) -> Bool {
		view is SecureView || view.subviews.contains { containsSecureView($0) }
	}
	#endif
	
}

#if os(iOS)

// MARK: - Probe

/// A value that drives the content of the probe.
@MainActor @Observable private final class ProbeModel {
	var value: Int = 0
}

/// Records the values the probe view is created or updated with.
@MainActor private final class ProbeRecorder {
	var values: [Int] = []
}

/// Protected content that records its updates.
private struct ProbeRootView: View {
	let model: ProbeModel
	let recorder: ProbeRecorder
	
	var body: some View {
		ProbeRepresentable(value: model.value, recorder: recorder)
			.secure()
	}
}

/// A view that records the values it is created or updated with.
private struct ProbeRepresentable: UIViewRepresentable {
	let value: Int
	let recorder: ProbeRecorder
	
	func makeUIView(context: Context) -> UIView {
		recorder.values.append(value)
		return UIView()
	}
	
	func updateUIView(_ uiView: UIView, context: Context) {
		recorder.values.append(value)
	}
}
#endif
