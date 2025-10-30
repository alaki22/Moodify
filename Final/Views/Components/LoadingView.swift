//
//  LoadingView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct LoadingView: View {
    let color: Color
    
    var body: some View {
        VStack {
            Spacer()
            ProgressView()
                .scaleEffect(1.5)
                .tint(color)
            Text("Creating your playlist...")
                .font(.body)
                .foregroundColor(color)
                .padding(.top, 10)
            Spacer()
        }
    }
}
