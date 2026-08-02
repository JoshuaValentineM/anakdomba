//
//  AdaptiveGlassEffect.swift
//  AnakDomba
//
//  Uses native Liquid Glass on iOS 26 and a material treatment on older systems.
//

import SwiftUI

private struct AdaptiveGlassEffectModifier<EffectShape: Shape>: ViewModifier {
    let shape: EffectShape

    @Environment(\.colorScheme) private var colorScheme

    @ViewBuilder
    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content.glassEffect(in: shape)
        } else {
            content
                .background(.ultraThinMaterial, in: shape)
                .overlay {
                    shape.stroke(AppTheme.cardStroke(for: colorScheme), lineWidth: 1)
                }
        }
    }
}

extension View {
    func adaptiveGlassEffect<EffectShape: Shape>(in shape: EffectShape) -> some View {
        modifier(AdaptiveGlassEffectModifier(shape: shape))
    }
}
