<p align="center">
<h1 align="center">DropZoneModifier</h1>
</p>

#### Supported Platforms
<img src="https://stefkors.com/api/platform/index.svg?os=macos,ios" />

A SwiftUI modifier that wraps any view in an animated dashed-circle drop zone overlay with pulsing glow effects.

## Install

Add the package to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/StefKors/DropZoneModifier.git", from: "1.0.0")
]
```

## Usage

```swift
import DropZoneModifier

Text("Drop files here")
    .frame(width: 200, height: 200)
    .dropzone()
```

**License**
MIT © DropZoneModifier
