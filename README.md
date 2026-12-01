# ImageRenderer

A SwiftUI demo that exports a game score card as a PNG. The Pixel Dash example shows a high score and best combo for the Neon Circuit track. The same SwiftUI view appears on screen and in the exported image.

## Screenshot

![Pixel Dash score card with a purple-to-pink gradient and a Create Image button](docs/score-card.png)

## Run the demo

1. Open `ImageRenderer.xcodeproj` in Xcode with iOS 27.2 support.
2. Select the **ImageRenderer** scheme and an iPhone simulator running iOS 27.2 or later.
3. Choose **Run** (⌘R).
4. Tap **Create Image** to generate a PNG, then tap **Share Card** to open the system share sheet.

## Why use ImageRenderer?

- **Export a single SwiftUI view.** The PNG contains the gradient, score, and best combo from `ScoreCard`. The **Create Image** and **Share Card** buttons sit outside that view.
- **Set the output resolution.** The renderer scales the 320-point-wide card to 1080 pixels using `1080 / 320`, independent of the device’s display scale. The PNG preserves transparency around the rounded corners.
- **Reuse the layout.** Changes to the gradient, typography, or layout in `ScoreCard` appear on screen and in the next PNG you create.

## How export works

- `ScoreCard` defines the card layout and styling.
- `CardExporter` uses SwiftUI’s `ImageRenderer` to render the card and writes the PNG to a temporary directory.
- `ContentView` passes the PNG’s file URL to `ShareLink`.
