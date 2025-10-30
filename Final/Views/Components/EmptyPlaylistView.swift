//
//  EmptyPlaylistView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct EmptyPlaylistView: View {
    let color: Color
    
    var body: some View {
        VStack {
            Spacer()
            Text("No songs found")
                .font(.body)
                .foregroundColor(color)
            Spacer()
        }
    }
}
