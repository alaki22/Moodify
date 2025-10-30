//
//  NowPlayingView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct NowPlayingView: View {
    @Binding var selectedMood: Mood?
    @Environment(\.dismiss) var dismiss
    
    @ObservedObject private var playerManager = AppDependencies.shared.playerManager

    var body: some View {
        if let song = playerManager.currentSong {
            ZStack {
                (selectedMood?.color ?? Color.purple)
                    .ignoresSafeArea()

                VStack(spacing: 20) {
                    HStack {
                        Spacer()
                        Button {
                            playerManager.stop()
                            dismiss()
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.title)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal)

                    Spacer()

                    AsyncImage(url: URL(string: song.artworkUrl100)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 250, height: 250)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(radius: 10)

                    Text(song.trackName)
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    Text(song.artistName)
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)

                    Spacer()

                    SoundWaveView(isPlaying: $playerManager.isPlaying)
                        .padding(.bottom, 40)
                    
                    HStack(spacing: 40) {
                        Button(action: {
                            playerManager.playPrevious()
                        }) {
                            Image(systemName: "backward.fill")
                                .font(.title)
                        }
                        .opacity(playerManager.isFirstSong ? 0.2 : 1)

                        Button(action: {
                            playerManager.togglePlayPause()
                        }) {
                            Image(systemName: playerManager.isPlaying ? "pause.fill" : "play.fill")
                                .font(.title)
                        }

                        Button(action: {
                            playerManager.playNext()
                        }) {
                            Image(systemName: "forward.fill")
                                .font(.title)
                        }
                        .opacity(playerManager.isLastSong ? 0.2 : 1)
                    }
                    .foregroundColor(.white)
                    .font(.largeTitle)

                    Spacer()
                }
                .padding(.vertical)
            }
        }
    }
}
