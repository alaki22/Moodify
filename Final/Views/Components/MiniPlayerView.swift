//
//  MiniPlayerView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct MiniPlayerView: View {
    @Binding var showFullPlayer: Bool
    @Binding var selectedMood: Mood?
    
    @ObservedObject private var playerManager = AppDependencies.shared.playerManager
    
    var body: some View {
        if let song = playerManager.currentSong {
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: song.artworkUrl100)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Rectangle()
                        .fill(Color.white.opacity(0.3))
                }
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(song.trackName)
                        .font(.headline)
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    Text(song.artistName)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.8))
                        .lineLimit(1)
                }

                Spacer()
                
                Button {
                    playerManager.togglePlayPause()
                } label: {
                    Image(systemName: playerManager.isPlaying ? "pause.fill" : "play.fill")
                        .foregroundColor(.white)
                        .padding(8)
                }

                Button {
                    playerManager.stop()
                } label: {
                    Image(systemName: "xmark")
                        .foregroundColor(.white.opacity(0.7))
                        .padding(8)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
            .background((selectedMood?.color ?? .blue).opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .onTapGesture {
                showFullPlayer = true
            }
            .gesture(
                DragGesture(minimumDistance: 10)
                    .onEnded { value in
                        if value.translation.height < -30 {
                            showFullPlayer = true
                        }
                    }
            )
        }
    }
}
