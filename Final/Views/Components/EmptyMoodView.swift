//
//  EmptyMoodView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct EmptyMoodView: View {
    var body: some View {
        VStack {
            Spacer()
            VStack(spacing: 20) {
                Text("Pick a mood to create your personalized playlist")
                    .font(.body)
                    .foregroundColor(.blue)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                Image(systemName: "wand.and.stars")
                    .font(.system(size: 50))
                    .foregroundColor(.blue.opacity(0.6))
            }
            Spacer()
        }
    }
}
