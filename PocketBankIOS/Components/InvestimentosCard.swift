//
//  InvestimentosCard.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import Foundation
import AVFoundation
import SwiftUI

struct InvestimentosCard: View {
    let title = Constants.Strings.investimentosTitulo
    let subTitle = Constants.Strings.investimentosSubTitulo
    let subTitle2 = Constants.Strings.investimentosSubTitulo2

    @Binding
    private var animationTrigger: Int

    let onOpenInvestments: () -> Void

    init(
        animationTrigger: Binding<Int>,
        onOpenInvestments: @escaping () -> Void
    ) {
        self._animationTrigger = animationTrigger
        self.onOpenInvestments = onOpenInvestments
    }

    @State private var coinSoundPlayer = CoinSoundPlayer()

    private let dollarFlights: [(x: CGFloat, y: CGFloat, delay: Double)] = [
        (-150, -100, 0.02),
        (-115, -145, 0.08),
        (-70, -120, 0.14),
        (-25, -165, 0.05),
        (30, -135, 0.17),
        (80, -160, 0.1),
        (125, -125, 0.2),
        (160, -90, 0.12)
    ]

    var body: some View {
        ZStack {
            ForEach(dollarFlights.indices, id: \.self) { index in
                let flight = dollarFlights[index]

                Image(systemName: "dollarsign")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Constants.Colors.progress)
                    .keyframeAnimator(
                        initialValue: 0.0,
                        trigger: animationTrigger
                    ) { symbol, progress in
                        symbol
                            .offset(
                                x: flight.x * CGFloat(progress),
                                y: flight.y * CGFloat(progress)
                            )
                            .opacity(sin(.pi * progress))
                            .scaleEffect(CGFloat(1 - 0.3 * progress))
                    } keyframes: { _ in
                        KeyframeTrack {
                            LinearKeyframe(0, duration: flight.delay)
                            LinearKeyframe(1, duration: 0.9)
                        }
                    }
            }

            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top, spacing: 12) {
                    Button(action: onOpenInvestments) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(title)
                                .font(.system(size: 14, weight: .bold))

                            Text(subTitle)
                                .font(.system(size: 13, weight: .thin))
                                .foregroundStyle(Constants.Colors.textGreenDark)

                            Text(subTitle2)
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(Constants.Colors.calmGreen)
                                .padding(.top, 13)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)

                    Button {
                        animationTrigger += 1
                    } label: {
                        Image(systemName: "dollarsign.circle.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(Constants.Colors.progress)
                            .padding(4)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Animar cifrões")
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                .white,
                in: RoundedRectangle(cornerRadius: 22)
            )
            .keyframeAnimator(
                initialValue: 0.0,
                trigger: animationTrigger
            ) { card, angle in
                card
                    .rotationEffect(.degrees(angle), anchor: .center)
                    .offset(y: -abs(angle) * 0.5)
            } keyframes: { _ in
                KeyframeTrack {
                    LinearKeyframe(0, duration: 0.04)
                    LinearKeyframe(-3, duration: 0.07)
                    LinearKeyframe(3, duration: 0.1)
                    LinearKeyframe(-2, duration: 0.1)
                    LinearKeyframe(2, duration: 0.1)
                    SpringKeyframe(0, duration: 0.3)
                }
            }
        }
        .onChange(of: animationTrigger) { _, _ in
            coinSoundPlayer.play()
        }
    }
}

final class CoinSoundPlayer {
    private static let soundData = createSoundData()
    private var player: AVAudioPlayer?

    func play() {
        do {
            let player = try AVAudioPlayer(data: Self.soundData)
            self.player = player
            guard player.prepareToPlay(), player.play() else {
                NSLog("Unable to play coin sound")
                return
            }
        } catch {
            NSLog("Failed to load coin sound: %@", String(describing: error))
        }
    }

    private static func createSoundData() -> Data {
        let sampleRate = 22_050
        let duration = 0.4
        let sampleCount = Int(Double(sampleRate) * duration)
        let dataSize = sampleCount * MemoryLayout<Int16>.size
        var data = Data()

        data.append(contentsOf: "RIFF".utf8)
        append(UInt32(36 + dataSize), to: &data)
        data.append(contentsOf: "WAVEfmt ".utf8)
        append(UInt32(16), to: &data)
        append(UInt16(1), to: &data)
        append(UInt16(1), to: &data)
        append(UInt32(sampleRate), to: &data)
        append(UInt32(sampleRate * MemoryLayout<Int16>.size), to: &data)
        append(UInt16(MemoryLayout<Int16>.size), to: &data)
        append(UInt16(16), to: &data)
        data.append(contentsOf: "data".utf8)
        append(UInt32(dataSize), to: &data)

        for index in 0..<sampleCount {
            let time = Double(index) / Double(sampleRate)
            let envelope = exp(-time * 9)
            let attack = min(time / 0.003, 1)
            let tone = sin(2 * Double.pi * 1_340 * time)
                + 0.6 * sin(2 * Double.pi * 1_980 * time)
                + 0.25 * sin(2 * Double.pi * 2_680 * time)
            let sampleValue = tone / 1.85 * envelope * attack * 0.7
            let sample = Int16(sampleValue * Double(Int16.max))
            append(UInt16(bitPattern: sample), to: &data)
        }

        return data
    }

    private static func append(_ value: UInt16, to data: inout Data) {
        data.append(UInt8(value & 0x00FF))
        data.append(UInt8(value >> 8))
    }

    private static func append(_ value: UInt32, to data: inout Data) {
        for byteIndex in 0..<4 {
            data.append(UInt8((value >> (byteIndex * 8)) & 0x000000FF))
        }
    }
}

#Preview {
    InvestimentosCard(
        animationTrigger: .constant(0),
        onOpenInvestments: {}
    )
        .padding()
        .background(Constants.Colors.backGroundGreen)
}
