//
//  MoodManager.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

class MoodManager: ObservableObject {
    @Published var selectedMood: Mood? {
        didSet {
            saveMoodToUserDefaults()
        }
    }
    
    init() {
        self.selectedMood = loadMoodFromUserDefaults()
    }
    
    private func saveMoodToUserDefaults() {
        if let mood = selectedMood {
            UserDefaults.standard.set(mood.name, forKey: "selectedMood")
            print("MoodManager: Saved mood: \(mood.name)")
        } else {
            UserDefaults.standard.removeObject(forKey: "selectedMood")
            print("MoodManager: Cleared saved mood")
        }
        UserDefaults.standard.synchronize()
    }
    
    private func loadMoodFromUserDefaults() -> Mood? {
        guard let savedName = UserDefaults.standard.string(forKey: "selectedMood") else {
            print("MoodManager: No saved mood found")
            return nil
        }
        
        let foundMood = moods.first(where: { $0.name == savedName })
        if let mood = foundMood {
            print("MoodManager: Loaded mood: \(mood.name)")
        } else {
            print("MoodManager: Invalid saved mood name: \(savedName)")
            UserDefaults.standard.removeObject(forKey: "selectedMood")
        }
        
        return foundMood
    }
}
