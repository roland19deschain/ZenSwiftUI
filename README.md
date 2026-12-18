# ZenSwiftUI

[![Swift 6.4](https://img.shields.io/badge/Swift-6.4-orange.svg)](https://swift.org)
[![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20Mac%20Catalyst-lightgrey.svg)](https://developer.apple.com/ios/)
[![Swift Package Manager](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

ZenSwiftUI is a collection of convenient and concise extensions and views for SwiftUI: conditional modifiers,
lazy and adaptive views, hex colors, a stretchy scroll effect, the share sheet, protection of a view from screen
capture, keyboard dismissal, the idle timer and device orientation.

## Requirements

- **iOS** 26.0+, including Mac Catalyst and Mac (Designed for iPad)
- The pure SwiftUI helpers (`if`, `LazyView`, colors, `stretchy`) also work on macOS, tvOS, watchOS and visionOS 26.0+
- Xcode with Swift 6.4+
- Depends on [ZenUIKit](https://github.com/roland19deschain/ZenUIKit) (resolved automatically by SPM)

## Installation

ZenSwiftUI is distributed via [Swift Package Manager](https://swift.org/package-manager/):

```swift
dependencies: [
	.package(url: "https://github.com/roland19deschain/ZenSwiftUI.git", from: "2.0.0")
]
```

## Usage

### Modifiers

```swift
Text("Title")
	.if(isHighlighted) { $0.foregroundStyle(.red) }

Image(.header)
	.resizable()
	.scaledToFill()
	.stretchy // stretches when the scroll view is pulled down

Text(cardNumber)
	.secure() // visible on the screen, blank in screenshots and screen recordings

VideoPlayer(player: player)
	.applicationIdleTimerDisabled(isPlaying)
	.onRotate { orientation in print(orientation) }
```

### Views

```swift
NavigationLink("Details") {
	LazyView(DetailsView(model: model)) // built only when shown
}

AdaptableVHStack { // vertical in a compact width, horizontal otherwise
	Avatar()
	Details()
}

.sheet(isPresented: $isSharing) {
	ShareSheet(items: [url])
}
```

### Colors and helpers

```swift
Color(hex: 0xFF8800)
Color(hex: "#80FF8800") // AARRGGBB
Color.opaqueRandom

Button("Done") { hideKeyboard() }
```

Every public declaration is documented: use Quick Help in Xcode (⌥-click) for details and examples.

## License

ZenSwiftUI is released under an MIT license. See [LICENSE](LICENSE) for more information.
