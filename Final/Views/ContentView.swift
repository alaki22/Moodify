import SwiftUI

struct ContentView: View {
    @StateObject private var moodManager = MoodManager()
    @State private var showNowPlaying = false
    
    private let playerManager = AppDependencies.shared.playerManager
    
    var body: some View {
        ZStack {
            TabView {
                Tab("Mood Selector", systemImage: "wand.and.stars") {
                    MoodSelectorView(selectedMood: $moodManager.selectedMood)
                }
                
                Tab("Playlist", systemImage: "music.note.list") {
                    PlaylistView(
                        selectedMood: $moodManager.selectedMood,
                        showNowPlaying: $showNowPlaying
                    )
                }
            }
            .tint(moodManager.selectedMood?.color ?? .blue)
            
            VStack {
                Spacer()
                MiniPlayerView(
                    showFullPlayer: $showNowPlaying,
                    selectedMood: $moodManager.selectedMood
                )
                .padding(.horizontal, 16)
                .padding(.bottom, 52)
            }
        }
        .sheet(isPresented: $showNowPlaying) {
            NowPlayingView(selectedMood: $moodManager.selectedMood)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
