//
//  MoodGridView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct MoodGridView: View {
    @Binding var selectedMood: Mood?
    
    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 10) {
            ForEach(moods) { mood in
                MoodCard(
                    mood: mood,
                    isSelected: selectedMood?.id == mood.id,
                    selectedMoodColor: selectedMood?.color
                ) {
                    selectedMood = mood
                }
            }
        }
        .padding(.horizontal, 30)
    }
}
