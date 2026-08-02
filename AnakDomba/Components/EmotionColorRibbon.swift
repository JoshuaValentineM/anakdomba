//
//  EmotionColorRibbon.swift
//  AnakDomba
//
//  Created by OpenAI on 06/07/26.
//

import SwiftUI

struct EmotionColorRibbon: View {
    var height: CGFloat = 8
    
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        Capsule()
            .fill(
                LinearGradient(
                    colors: AppTheme.emotionRibbonColors(for: colorScheme),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .frame(height: height)
            .overlay(
                Capsule()
                    .stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
            )
            .accessibilityHidden(true)
    }
}
