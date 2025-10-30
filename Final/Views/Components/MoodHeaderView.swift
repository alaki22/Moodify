//
//  MoodHeaderView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct MoodHeaderView: View {
    let selectedMood: Mood?
    @State private var animationTrigger = false
    
    var body: some View {
        VStack(spacing: 15) {
            ZStack {
                Circle()
                    .fill(selectedMood?.color.opacity(0.2) ?? Color.gray.opacity(0.5))
                    .frame(width: 120, height: 120)
                    .scaleEffect(selectedMood != nil && animationTrigger ? 1.1 : 1.0)
                    .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: animationTrigger)
                
                VStack(spacing: 5) {
                    Image(systemName: "headphones")
                        .font(.system(size: 25))
                        .foregroundColor(.white)
                    
                    Text(selectedMood?.name ?? "Pick a Mood")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                }
            }
        }
        .onAppear {
            if selectedMood != nil {
                animationTrigger = true
            }
        }
        .onChange(of: selectedMood) { oldValue, newValue in
            animationTrigger = newValue != nil
        }
    }
}
