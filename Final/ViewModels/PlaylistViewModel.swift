//
//  PlaylistViewModel.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//
import SwiftUI

@MainActor
final class PlaylistViewModel: ObservableObject {
    @Published var songs: [Song] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let fetchSongsUseCase: FetchSongsUseCase
    private let playerManager: PlayerManager
    
    init(
        fetchSongsUseCase: FetchSongsUseCase = AppDependencies.shared.fetchSongsUseCase,
        playerManager: PlayerManager = AppDependencies.shared.playerManager
    ) {
        self.fetchSongsUseCase = fetchSongsUseCase
        self.playerManager = playerManager
    }
    
    func fetchSongs(for mood: Mood) {
        isLoading = true
        errorMessage = nil
        songs = []

        Task {
            do {
                let result = try await fetchSongsUseCase.execute(for: mood)
                self.playerManager.updatePlaylist(with: result)
                self.songs = result
            } catch {
                self.errorMessage = error.localizedDescription
                print("Error fetching songs: \(error)")
            }
            self.isLoading = false
        }
    }
}
