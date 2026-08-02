//
//  EmotionStoneShape.swift
//  AnakDomba
//
//  Created by OpenAI on 06/07/26.
//

import SwiftUI

struct EmotionStoneShape: Shape {
    let variant: Int
    
    func path(in rect: CGRect) -> Path {
        let variant = variant % 4
        let point: (CGFloat, CGFloat) -> CGPoint = { x, y in
            CGPoint(x: rect.minX + rect.width * x, y: rect.minY + rect.height * y)
        }
        
        var path = Path()
        
        switch variant {
        case 0:
            path.move(to: point(0.50, 0.04))
            path.addCurve(to: point(0.96, 0.42), control1: point(0.74, 0.00), control2: point(0.96, 0.18))
            path.addCurve(to: point(0.75, 0.94), control1: point(1.00, 0.66), control2: point(0.94, 0.88))
            path.addCurve(to: point(0.22, 0.86), control1: point(0.57, 1.02), control2: point(0.32, 0.98))
            path.addCurve(to: point(0.06, 0.36), control1: point(0.04, 0.72), control2: point(0.00, 0.50))
            path.addCurve(to: point(0.50, 0.04), control1: point(0.14, 0.14), control2: point(0.27, 0.06))
        case 1:
            path.move(to: point(0.42, 0.03))
            path.addCurve(to: point(0.94, 0.28), control1: point(0.67, -0.02), control2: point(0.86, 0.08))
            path.addCurve(to: point(0.86, 0.82), control1: point(1.04, 0.52), control2: point(1.00, 0.72))
            path.addCurve(to: point(0.34, 0.96), control1: point(0.70, 0.98), control2: point(0.50, 1.02))
            path.addCurve(to: point(0.05, 0.50), control1: point(0.12, 0.88), control2: point(0.02, 0.72))
            path.addCurve(to: point(0.42, 0.03), control1: point(0.08, 0.24), control2: point(0.20, 0.08))
        case 2:
            path.move(to: point(0.56, 0.05))
            path.addCurve(to: point(0.96, 0.36), control1: point(0.78, 0.00), control2: point(0.96, 0.14))
            path.addCurve(to: point(0.88, 0.72), control1: point(0.98, 0.50), control2: point(0.96, 0.62))
            path.addCurve(to: point(0.40, 0.96), control1: point(0.72, 0.94), control2: point(0.58, 1.02))
            path.addCurve(to: point(0.06, 0.62), control1: point(0.16, 0.92), control2: point(0.04, 0.82))
            path.addCurve(to: point(0.18, 0.20), control1: point(0.02, 0.40), control2: point(0.06, 0.28))
            path.addCurve(to: point(0.56, 0.05), control1: point(0.28, 0.10), control2: point(0.40, 0.10))
        default:
            path.move(to: point(0.47, 0.02))
            path.addCurve(to: point(0.91, 0.20), control1: point(0.68, 0.00), control2: point(0.84, 0.06))
            path.addCurve(to: point(0.94, 0.66), control1: point(1.02, 0.42), control2: point(1.02, 0.56))
            path.addCurve(to: point(0.62, 0.96), control1: point(0.84, 0.84), control2: point(0.78, 0.96))
            path.addCurve(to: point(0.12, 0.78), control1: point(0.36, 1.02), control2: point(0.16, 0.94))
            path.addCurve(to: point(0.10, 0.24), control1: point(0.02, 0.58), control2: point(0.02, 0.38))
            path.addCurve(to: point(0.47, 0.02), control1: point(0.18, 0.10), control2: point(0.28, 0.04))
        }
        
        path.closeSubpath()
        return path
    }
}
