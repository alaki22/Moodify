//
//  PlayerManager.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import AVFoundation

final class PlayerManager: ObservableObject {
    @Published var isPlaying = false
    @Published var currentSong: Song?
    @Published var songs: [Song] = []
    
    private var player: AVPlayer?
    private var playerObserver: NSObjectProtocol?
    
    var isFirstSong: Bool {
        guard let currentSong = currentSong,
              let currentIndex = songs.firstIndex(of: currentSong) else { return false }
        return currentIndex == 0
    }
    
    var isLastSong: Bool {
        guard let currentSong = currentSong,
              let currentIndex = songs.firstIndex(of: currentSong) else { return false }
        return currentIndex == songs.count - 1
    }
    
    init() {
        setupAudioSession()
        setupPlayerObserver()
    }
    
    deinit {
        if let observer = playerObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }
    
    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to setup audio session: \(error)")
        }
    }
    
    private func setupPlayerObserver() {
        playerObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.playNext()
        }
    }
    
    func play(song: Song) {
        guard let songPreview = song.previewUrl,
              let url = URL(string: songPreview) else { return }
        
        player?.pause()
        player = AVPlayer(url: url)
        player?.play()
        currentSong = song
        isPlaying = true
    }
    
    func updatePlaylist(with newSongs: [Song]) {
        self.songs = newSongs
        
        
        if let currentSong = currentSong, !songs.contains(currentSong) {
            stop()
        }
    }
    
    func pause() {
        player?.pause()
        isPlaying = false
    }

    func resume() {
        player?.play()
        isPlaying = true
    }
    
    func stop() {
        player?.pause()
        player = nil
        isPlaying = false
        currentSong = nil
    }
    
    func togglePlayPause() {
        if isPlaying {
            pause()
        } else if currentSong != nil {
            resume()
        }
    }
    
    func playNext() {
        guard let currentSong = currentSong,
              let currentIndex = songs.firstIndex(of: currentSong),
              currentIndex + 1 < songs.count else {
            isPlaying = false
            stop()
            return
        }
         
        let nextSong = songs[currentIndex + 1]
        self.currentSong = nextSong
        play(song: nextSong)
    }

    func playPrevious() {
        guard let currentSong = currentSong,
              let currentIndex = songs.firstIndex(of: currentSong),
              currentIndex > 0 else { return }

        let previousSong = songs[currentIndex - 1]
        play(song: previousSong)
    }
}
