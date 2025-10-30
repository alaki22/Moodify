//
//  PlaylistContentView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct PlaylistContentView: View {
    let selectedMood: Mood?
    let songs: [Song]
    let isLoading: Bool
    let errorMessage: String?
    @Binding var showNowPlaying: Bool
    
    private let playerManager = AppDependencies.shared.playerManager
    
    var body: some View {
        if let selectedMood = selectedMood {
            if isLoading {
                LoadingView(color: selectedMood.color)
            } else if let errorMessage = errorMessage {
                ErrorView(message: errorMessage, color: selectedMood.color)
            } else if songs.isEmpty {
                EmptyPlaylistView(color: selectedMood.color)
            } else {
                SongListView(
                    songs: songs,
                    accentColor: selectedMood.color,
                    showNowPlaying: $showNowPlaying
                )
            }
        } else {
            EmptyMoodView()
        }
    }
}
