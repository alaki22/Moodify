//
//  Song.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

struct Song: Identifiable, Codable, Equatable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let artworkUrl100: String
    let previewUrl: String?
    
    var id: Int { trackId }
}
