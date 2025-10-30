//
//  SongListView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct SongListView: View {
    let songs: [Song]
    let accentColor: Color
    @Binding var showNowPlaying: Bool
    
    private let playerManager = AppDependencies.shared.playerManager
    
    var body: some View {
        List(songs) { song in
            SongRow(
                song: song,
                accentColor: accentColor,
                showNowPlaying: $showNowPlaying
            )
            .listRowBackground(Color.clear)
            .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
    }
}
