//
//  Moods.swift
//  Final
//
//  Created by Ana Lakirbaia on 23.07.25.
//

import SwiftUI

public let moods: [Mood] = [
    .init(name: "Happy", icon: "😄", color: .yellow, term: "upbeat"),
    .init(name: "Sad", icon: "😢", color: .blue, term: "sad"),
    .init(name: "Chill", icon: "😎", color: .teal, term: "chill"),
    .init(name: "Road Trip", icon: "🚘", color: .green, term: "roadtrip"),
    .init(name: "Latino", icon: "💃", color: .red, term: "reggaeton"),
    .init(name: "Calm", icon: "🧘‍♀️", color: .purple, term: "meditation")
]

public struct Mood: Identifiable, Equatable {
    public let id = UUID()
    public let name: String
    public let icon: String
    public let color: Color
    public let term: String
}

extension Mood {
    static func loadFromUserDefaults() -> Mood? {
        guard let savedName = UserDefaults.standard.string(forKey: "selectedMood") else {
            return nil
        }
        return moods.first(where: { $0.name == savedName })
    }
}
