//
//  ContentView.swift
//  ImageRenderer
//
//  Created by Almira Khafizova on 30.11.26.
//

import SwiftUI

struct ContentView: View {
  private var card: ScoreCard {
    ScoreCard(headline: "New High Score", score: 76_840, bestCombo: 24)
  }
  
  @Environment(\.colorScheme) private var colorScheme
  
  @State private var renderFailed = false
  @State private var shareURL: URL?
  
  var body: some View {
    
    VStack(spacing: 32){
      card
      
      Group {
        if let shareURL {
          ShareLink(item: shareURL) {
            Label("Share Card", systemImage: "square.and.arrow.up")
          }
        } else {
          Button(action: exportCard) {
            Label("Create Image", systemImage: "photo")
          }
        }
      }
      .buttonStyle(CardActionStyle())

      if renderFailed {
        Text("Couldn't Create Image")
          .font(.footnote)
          .foregroundStyle(.red)
      }
    }
  }
  
  @MainActor
  private func exportCard(){
    let configured = card.environment(\.colorScheme, colorScheme)
    
    guard let url = CardExporter.pngFile(from: configured) else {
      renderFailed = true
      return
    }
    shareURL = url
    renderFailed = false
  }
}

private struct CardActionStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .font(.subheadline.weight(.semibold))
      .foregroundStyle(.white)
      .padding(.horizontal, 24)
      .padding(.vertical, 12)
      .frame(minHeight: 44)
      .background {
        LinearGradient(
          colors: [
            Color(red: 0.31, green: 0.16, blue: 0.65),
            Color(red: 0.55, green: 0.18, blue: 0.43)
          ],
          startPoint: .leading,
          endPoint: .trailing
        )
      }
      .clipShape(Capsule())
      .opacity(configuration.isPressed ? 0.78 : 1)
  }
}

#Preview {
  ContentView()
}
