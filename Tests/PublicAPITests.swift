import XCTest
import SwiftUI
import ZenSwiftUI

/// Uses the public API without `@testable`, as a client of the library does.
@MainActor final class PublicAPITests: XCTestCase {
	
	#if !os(macOS)
	func testAdaptableStackCanBeCreated() {
		// The stack used to have only the internal memberwise initializer.
		let stack = AdaptableVHStack {
			Text("First")
			Text("Second")
		}
		XCTAssertTrue(type(of: stack) == AdaptableVHStack<TupleView<(Text, Text)>>.self)
	}
	#endif
	
	func testLazyViewCanBeCreated() {
		let view = LazyView(Text("Content"))
		XCTAssertNotNil(view.body)
	}
	
}
