//
//  PlaylistHeaderView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct PlaylistHeaderView: View {
    let mood: Mood
    
    var body: some View {
        HStack {
            Text("\(mood.name) \(mood.icon)")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(mood.color)
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 20)
        .padding(.bottom, 10)
    }
}
