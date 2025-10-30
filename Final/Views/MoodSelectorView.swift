//
//  MoodSelectorView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//
import SwiftUI

struct MoodSelectorView: View {
    @Binding var selectedMood: Mood?
    
    private var backgroundColor: Color {
        selectedMood?.color.opacity(0.1) ?? Color.blue.opacity(0.1)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    MoodHeaderView(selectedMood: selectedMood)
                    MoodGridView(selectedMood: $selectedMood)
                    Spacer()
                }
                .padding(.top, 20)
            }
            .navigationBarHidden(true)
        }
    }
}
