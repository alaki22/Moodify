//
//  SoundWaveView.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

struct SoundWaveView: View {
    let barCount = 30
    let barWidth: CGFloat = 5
    let spacing: CGFloat = 4

    @Binding var isPlaying: Bool

    private let barFrequencies = (0..<30).map { _ in Double.random(in: 1.5...3.5) }
    private let phaseOffsets = (0..<30).map { _ in Double.random(in: 0...(2 * .pi)) }

    @State private var startTime: TimeInterval?
    @State private var lastPauseOffset: TimeInterval = 0
    @State private var currentTime: TimeInterval = 0
    @State private var smoothedTime: TimeInterval = 0

    let timer = Timer.publish(every: 1/60, on: .main, in: .common).autoconnect()

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<barCount, id: \.self) { index in
                let t = smoothedTime
                let wave = sin((t * barFrequencies[index]) + phaseOffsets[index])
                let normalized = (wave + 1) / 2
                let barHeight = 20 + normalized * 50

                Capsule()
                    .fill(Color.white.opacity(isPlaying ? 0.8 : 0.2))
                    .frame(width: barWidth, height: barHeight)
                    .animation(.easeOut(duration: 0.2), value: barHeight)
            }
        }
        .frame(height: 80)
        .onReceive(timer) { date in
            let now = date.timeIntervalSinceReferenceDate

            if isPlaying {
                if startTime == nil {
                    startTime = now - lastPauseOffset
                }
                currentTime = now - (startTime ?? now)
            } else {
                if let start = startTime {
                    lastPauseOffset = now - start
                }
                startTime = nil
            }

            withAnimation(.linear(duration: 1/60)) {
                smoothedTime = currentTime
            }
        }
    }
}
