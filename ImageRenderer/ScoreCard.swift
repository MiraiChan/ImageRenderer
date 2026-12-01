import SwiftUI

struct ScoreCard: View {
  let headline: String
  let score: Int
  let bestCombo: Int

  var body: some View {
    VStack(alignment: .leading, spacing: 22) {
      HStack {
        Label("Pixel Dash", systemImage: "bolt.fill")
          .font(.subheadline.weight(.semibold))
        Spacer(minLength: 12)
        Text("Neon Circuit")
          .font(.caption.weight(.medium))
          .foregroundStyle(.white.opacity(0.85))
      }

      VStack(alignment: .leading, spacing: 2) {
        Text(headline)
          .font(.headline)
        Text(score, format: .number)
          .font(.system(size: 60, weight: .black, design: .rounded))
          .monospacedDigit()
          .lineLimit(1)
          .minimumScaleFactor(0.6)
          .accessibilityLabel("\(score.formatted()) points")
        Text("points")
          .font(.subheadline)
          .foregroundStyle(.white.opacity(0.85))
          .accessibilityHidden(true)
      }

      Divider()
        .overlay(.white.opacity(0.25))

      Label("Best combo · ×\(bestCombo)", systemImage: "flame.fill")
        .font(.subheadline.weight(.semibold))
    }
    .foregroundStyle(.white)
    .padding(24)
    .frame(width: 320, alignment: .leading)
    .background {
      LinearGradient(
        colors: [
          Color(red: 0.10, green: 0.09, blue: 0.26),
          Color(red: 0.31, green: 0.16, blue: 0.65),
          Color(red: 0.55, green: 0.18, blue: 0.43)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
      )
    }
    .clipShape(.rect(cornerRadius: 28))
  }
}

#Preview {
  ScoreCard(headline: "New High Score", score: 76_840, bestCombo: 24)
}
