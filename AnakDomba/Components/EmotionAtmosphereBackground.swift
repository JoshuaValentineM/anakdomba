//
//  EmotionAtmosphereBackground.swift
//  AnakDomba
//
//  Created by OpenAI on 06/07/26.
//

import SwiftUI

struct EmotionAtmosphereBackground: View {
    enum Style {
        case home
        case emotion(Color)
    }
    
    let style: Style
    
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        ZStack {
            AppTheme.baseBackground(for: colorScheme)
            
            LinearGradient(
                colors: gradientColors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .opacity(colorScheme == .dark ? 0.88 : 1)
            
            LinearGradient(
                colors: [
                    AppTheme.baseBackground(for: colorScheme).opacity(colorScheme == .dark ? 0.08 : 0.18),
                    AppTheme.baseBackground(for: colorScheme).opacity(colorScheme == .dark ? 0.82 : 0.68)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }
    
    private var gradientColors: [Color] {
        switch style {
        case .home:
            return AppTheme.homeEmotionMix(for: colorScheme)
        case .emotion(let color):
            return AppTheme.emotionWash(accentColor: color, scheme: colorScheme)
        }
    }
}
