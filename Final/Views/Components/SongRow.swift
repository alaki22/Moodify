//
//  SongRow.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct SongRow: View {
    let song: Song
    let accentColor: Color
    @Binding var showNowPlaying: Bool
    
    @ObservedObject private var playerManager = AppDependencies.shared.playerManager
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: song.artworkUrl100)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(accentColor.opacity(0.3))
            }
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(song.trackName)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(accentColor)
                    .lineLimit(1)
                
                Text(song.artistName)
                    .font(.system(size: 14))
                    .foregroundColor(accentColor.opacity(0.7))
                    .lineLimit(1)
            }
            
            Spacer()
            
            Button(action: {
                if playerManager.currentSong == song && playerManager.isPlaying {
                    showNowPlaying = false
                    playerManager.pause()
                } else {
                    playerManager.play(song: song)
                    showNowPlaying = true
                }
            }) {
                Circle()
                    .fill(accentColor)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: (playerManager.currentSong == song && playerManager.isPlaying) ? "pause.fill" : "play.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                    )
            }
        }
        .padding(.vertical, 8)
    }
}
