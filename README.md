<p align="center">
  <img src="StickyNotes/Assets.xcassets/AppIcon.appiconset/AppIcon.png" width="120" height="120" alt="StickyNotes App Icon" style="border-radius: 26px;" />
</p>

<h1 align="center">StickyNotes</h1>

<p align="center">
  <strong>A tactile, spatial sticky-notes board built natively in SwiftUI for Apple platforms.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-5.0+-F05138?style=flat-square&logo=swift&logoColor=white" alt="Swift" />
  <img src="https://img.shields.io/badge/SwiftUI-Native-007AFF?style=flat-square&logo=apple&logoColor=white" alt="SwiftUI" />
  <img src="https://img.shields.io/badge/Platforms-iOS%20%7C%20iPadOS%20%7C%20macOS%20%7C%20visionOS-18181B?style=flat-square" alt="Platforms" />
</p>

---

## Overview

**StickyNotes** reimagines quick ephemeral notes as a physical, tactile wall and board rather than a cluttered to-do list. Designed around Apple Human Interface Guidelines and spatial memory, every board lives on a customizable room wall with real-world board proportions, distinct surface materials, and crisp native SwiftUI motion.

## Highlights

- **Tactile Room & Board Architecture** — Clean separation of room walls (`WallModal`, `RoomBackgroundView`) and mounted boards (`BoardModal`, `BoardView`) supporting multiple wall finishes (painted plaster palette, ceramic tile, apartment brick, oak slats) and board surfaces (Natural Cork, Studio Linen, Frosted Glass, Midnight Slate).
- **Real-World Board Proportions** — Board sizes (`Office 36"×24"` and `Wall 60"×36"`) scaled directly to physical `3"×3"` sticky note ratios.
- **Native Asset & Design System** — Strongly typed Swift Asset Symbol Extensions (`ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS`) across adaptive Light/Dark color sets (`BoardColors`, `WallPaintColors`, `LaunchBackground`) and photographic surface textures (`Textures`).
- **Animated Vector Splash Screen** — Pure SwiftUI `SplashView` with spring choreography, `Path.trim` crimson thread draw-on animation, adaptive Light/Dark launch surface, and full `accessibilityReduceMotion` support.
- **Multi-Platform Ready** — Configured with modern Xcode file-system-synchronized groups targeting iOS, iPadOS, macOS, and visionOS.

## Project Structure

```text
StickyNotes/
├── MyApp.swift                  # App entry point & splash-to-workspace transition
├── SplashView.swift             # Pure SwiftUI animated vector splash screen
├── ContentView.swift            # Root workspace container
├── RoomBackgroundView.swift     # Wall textures & studio paint rendering
├── BoardView.swift              # Mounted board surface & frame rendering
├── Modals/
│   ├── RoomModal.swift          # Room configuration model
│   ├── WallModal.swift          # Wall finish & paint options
│   └── BoardModal.swift         # Board material & real-world size models
└── Assets.xcassets/
    ├── AppIcon.appiconset       # 1024×1024 vector-rendered iOS app icon
    ├── LaunchBackground.colorset
    ├── BoardColors/             # Adaptive Linen, Glass, Slate & Cork color sets
    ├── WallPaintColors/         # 6 studio wall paint color sets
    └── Textures/                # High-resolution tile, brick, oak & cork textures
```

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/RajeshBudhiraja/StickyNotes.git
   ```
2. Open `StickyNotes.xcodeproj` in Xcode.
3. Select an iOS Simulator (or Apple platform target) and press **⌘R** to build and run.

## Roadmap

- [x] Tactile app icon & animated SwiftUI splash screen
- [x] Room wall & board material system with typed Asset Catalog colors and textures
- [ ] Freeform spatial note placement, drag-to-stick staging, and overlap stack reordering
- [ ] Many-to-many pin-to-pin threads & crumple-to-bin physics
- [ ] Dynamic Island Live Activities & Home Screen Widgets
