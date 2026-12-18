// swift-tools-version: 6.4

import PackageDescription

let package = Package(
	name: "ZenSwiftUI",
	// The UIKit-based components are built for iOS, including Mac Catalyst and Mac (Designed for iPad);
	// the pure SwiftUI ones for every platform. All platforms are declared with the minimum versions
	// of the dependencies, so that the package builds for any destination, including "My Mac".
	platforms: [
		.iOS(.v26),
		.macCatalyst(.v26),
		.macOS(.v26),
		.tvOS(.v26),
		.watchOS(.v26),
		.visionOS(.v26)
	],
	products: [
		.library(
			name: "ZenSwiftUI",
			type: .static,
			targets: ["ZenSwiftUI"]
		)
	],
	dependencies: [
		.package(url: "https://github.com/roland19deschain/ZenUIKit", from: "3.0.1")
	],
	targets: [
		.target(
			name: "ZenSwiftUI",
			dependencies: [
				.product(name: "ZenUIKit", package: "zenuikit")
			],
			path: "Sources/"
		),
		.testTarget(
			name: "ZenSwiftUITests",
			dependencies: ["ZenSwiftUI"],
			path: "Tests/"
		)
	],
	swiftLanguageModes: [.v6]
)
