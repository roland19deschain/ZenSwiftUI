# AGENTS.md

Guidance for AI coding agents working in this repository, including Claude Code: this is the only agent guide,
there is no separate `CLAUDE.md`.

## Project overview

ZenSwiftUI is a library of SwiftUI extensions and views: conditional modifiers (`if`), lazy and adaptive views,
colors from hex strings, a stretchy scroll effect, and UIKit-backed helpers — the share sheet, protection of a view
from screen capture (`secure()`), keyboard dismissal, the idle timer, device orientation and interface idiom.

- Distribution: **Swift Package Manager only** (CocoaPods support was dropped — do not add a podspec).
- Swift tools version: **6.4**, language mode: **Swift 6** (strict concurrency checking is on).
- Platforms: **iOS 26+**, including Mac Catalyst and Mac (Designed for iPad), for the UIKit-backed helpers;
  the pure SwiftUI helpers also build for macOS, tvOS, watchOS and visionOS 26+.
- Product: a single **static** library `ZenSwiftUI`.
- Dependency: [ZenUIKit](https://github.com/roland19deschain/ZenUIKit) (`SecureView`), which brings ZenSwift
  and ZenCoreGraphics. Keep the major versions of the shared dependencies compatible with the sibling libraries.

## Layout

```
Package.swift
Sources/
  Extensions/SwiftUI/<Type>/<Type>+<Feature>.swift   extensions of SwiftUI types (View, Color)
  Views/                                             reusable views (LazyView, AdaptableVHStack, ShareSheet)
Tests/                                               XCTest target
```

### Platform availability
- Files that use UIKit are wrapped in `#if os(iOS)` (this includes Mac Catalyst and Mac (Designed for iPad)).
- `AdaptableVHStack` is wrapped in `#if !os(macOS)`: size classes are unavailable on macOS.
- The other files build for every platform. The manifest declares all platforms with the minimum versions
  of the dependencies, so that the package builds for any destination, including the default "My Mac" of Xcode.

## Build & test

```bash
swift build
swift test
# every destination must build:
xcodebuild -scheme ZenSwiftUI -destination 'generic/platform=iOS' build
xcodebuild -scheme ZenSwiftUI -destination 'platform=macOS,variant=Mac Catalyst' build
xcodebuild -scheme ZenSwiftUI -destination 'generic/platform=tvOS' build
xcodebuild -scheme ZenSwiftUI -destination 'generic/platform=watchOS' build
xcodebuild -scheme ZenSwiftUI -destination 'generic/platform=visionOS' build
# the UIKit-backed tests run only on iOS:
xcodebuild test -scheme ZenSwiftUI -destination 'platform=iOS Simulator,name=<any iPhone>'
```

After code changes, build and run the tests to verify them; the build must stay free of warnings.
Tests without a host application have no window scene: a test that needs a window creates `UIWindow()`
and is marked `@available(iOS, deprecated: 26.0)` to keep the build free of deprecation warnings.

## Conventions

### Files and naming
- One feature per file, named `<ExtendedType>+<Feature>.swift`, placed in a folder named after the type.
- Every file imports only what it needs (`SwiftUI`, `UIKit`, `ZenUIKit`).

### Code style
- Indent with **tabs**.
- Blank lines keep the Xcode indentation: inside `{ ... }` a blank line consists of as many tabs as there are
  enclosing braces (one inside a type or an extension, two inside its method). Blank lines at the top level stay empty.
  Never strip this whitespace.
- Annotate the type of a local constant or variable when the compiler has to infer it from a non-trivial
  expression: arithmetic, `??`, ternary operators, collection literals, chains of closures.
  Do not annotate when the type is obvious: initializer calls, properties and methods with a known result type,
  casts and optional bindings of them.
- Avoid `static` stored properties and helper methods: keep logic in instance members or in a separate helper type
  whose instance does the work. Static convenience constructors (`Color.opaqueRandom`) are fine.
- Public extensions are declared as `public extension Type { ... }` with a blank line
  after the opening brace and before the closing brace.
- Long calls are split one argument per line (see existing files).
- Group declarations with `// MARK: - <Section>` comments.

### Public API
- The library is consumed by other projects: **do not rename, remove or change signatures/behaviour
  of public declarations** unless explicitly requested. Additive changes are fine; to fix a name,
  add the new declaration and deprecate the old one with `@available(*, deprecated, renamed:)`.
- A public view needs a public initializer: the memberwise initializer of a struct is internal.
- Value types conform to `Sendable` and `Equatable` whenever possible (view modifiers without closures included).

### Concurrency (Swift 6)
- `View`, `ViewModifier` and the representable protocols are isolated to the main actor; UIKit objects are
  accessed only from their methods or from the main queue.
- A `UIViewRepresentable` that hosts SwiftUI content keeps its `UIHostingController` (in the coordinator)
  and updates its `rootView` in `updateUIView(_:context:)`.

### Documentation
Every declaration has a `///` doc comment (no `/** */` blocks) in the following order:

````swift
/// One-sentence summary of what the declaration returns or does.
///
/// Optional discussion: when to use it, platform limitations, edge cases.
///
/// ```swift
/// Text("Title")
/// 	.if(isHighlighted) { $0.foregroundStyle(.red) }
/// ```
///
/// - Parameters:
///   - condition: The condition to evaluate.
///   - transform: The transform to apply to the view.
/// - Returns: The transformed view if the condition is `true`, otherwise the original view.
````

- Use `- Parameter name:` for a single parameter and `- Parameters:` with an indented list for several.
- Use `- Returns:`, `- Important:`, `- Warning:` (private UIKit hierarchy hacks, crashes).
- Code examples use fenced ```` ```swift ```` blocks; the results in examples must be correct (cover them with tests).
- Refer to code with backticks (`nil`, `true`, `View`), write "a Boolean value" for `Bool` results.
- Members that implement protocol requirements inherit their documentation.

## Repository rules
- Do not commit, push, tag or create branches unless the maintainer explicitly asks; leave changes in the working tree for review.
- Releases: commits go to `develop`, `master` is fast-forwarded to `develop`, the release is a lightweight
  tag in the `MAJOR.MINOR.PATCH` format (e.g. `2.0.0`) pushed together with both branches.
- `LICENSE` intentionally has no year in the copyright line.
