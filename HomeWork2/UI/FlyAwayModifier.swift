//
//  FlyAwayModifier.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

struct FlyAwayModifier: AnimatableModifier {
    var progress: CGFloat
    var travelX: CGFloat = 140
    var travelY: CGFloat = 320
    
    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }
    
    func body(content: Content) -> some View {
        let t = progress
        let oneMinusT = 1 - t
        
        let controlX: CGFloat = travelX * 0.4
        let controlY: CGFloat = -80
        
        let x = 2 * oneMinusT * t * controlX + t * t * travelX
        let y = 2 * oneMinusT * t * controlY + t * t * travelY
        
        let scale = 1 - 0.7 * t
        let rotation = Double(t) * 35
        let opacity = Double(1 - t)
        
        return
            content
            .scaleEffect(scale)
            .rotationEffect(.degrees(rotation))
            .offset(x: x, y: y)
            .opacity(opacity)
    }
}

extension View {
    func flyAway(active: Bool, onComplete: @escaping () -> Void) -> some View {
        modifier(FlyAwayController(active: active, onComplete: onComplete))
    }
}

private struct FlyAwayController: ViewModifier {
    let active: Bool
    let onComplete: () -> Void
    @State private var progress: CGFloat = 0
    
    func body(content: Content) -> some View {
        content
            .modifier(FlyAwayModifier(progress: progress))
            .onChange(of: active) { _, newValue in
                guard newValue else {
                    progress = 0
                    return
                }
                withAnimation(.easeIn(duration: 0.55)) {
                    progress = 1
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    onComplete()
                }
            }
    }
}
