//
//  MoodCard.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct MoodCard: View {
    let mood: Mood
    let isSelected: Bool
    let selectedMoodColor: Color?
    let action: () -> Void
    
    private var cardBackgroundColor: Color {
        if let selectedColor = selectedMoodColor {
            return selectedColor.opacity(0.2)
        } else {
            return Color.blue.opacity(0.1)
        }
    }
    
    private var textColor: Color {
        selectedMoodColor ?? Color.primary
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(cardBackgroundColor)
                        .frame(width: 140, height: 150)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(isSelected ? mood.color : Color.clear, lineWidth: 3)
                        )
                    VStack(spacing: 10) {
                        Text(mood.icon)
                            .font(.system(size: 40))
                            .scaleEffect(isSelected ? 1.3 : 1.0)
                            .animation(.easeInOut(duration: 0.2), value: isSelected)
                        
                        Text(mood.name)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(textColor)
                    }
                }
            }
        }
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}
