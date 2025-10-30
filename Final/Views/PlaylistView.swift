//
//  PlaylistView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct PlaylistView: View {
    @Binding var selectedMood: Mood?
    @Binding var showNowPlaying: Bool
    @StateObject private var viewModel = PlaylistViewModel()
    
    private let playerManager = AppDependencies.shared.playerManager

    private var backgroundColor: Color {
        selectedMood?.color.opacity(0.1) ?? Color.blue.opacity(0.1)
    }

    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 0) {
                if let mood = selectedMood {
                    PlaylistHeaderView(mood: mood)
                }

                PlaylistContentView(
                    selectedMood: selectedMood,
                    songs: viewModel.songs,
                    isLoading: viewModel.isLoading,
                    errorMessage: viewModel.errorMessage,
                    showNowPlaying: $showNowPlaying
                )
            }
        }
        .onAppear { handleMoodChange() }
        .onChange(of: selectedMood) { _, _ in handleMoodChange() }
    }
    
    private func handleMoodChange() {
        guard let mood = selectedMood else { return }
        viewModel.fetchSongs(for: mood)
    }
}
