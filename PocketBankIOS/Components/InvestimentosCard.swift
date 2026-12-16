//
//  InvestimentosCard.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import SwiftUI
import AVFoundation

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

    @State
    private var coinSoundPlayer: AVAudioPlayer?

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
                        playCoinSound()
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
    }

    private func playCoinSound() {
        guard let soundURL = Bundle.main.url(
            forResource: "coin-clink",
            withExtension: "wav"
        ) else {
            NSLog("Missing coin-clink.wav in the app bundle")
            return
        }

        do {
            let player = try AVAudioPlayer(contentsOf: soundURL)
            coinSoundPlayer = player
            guard player.prepareToPlay(), player.play() else {
                NSLog("Unable to play coin-clink.wav")
                return
            }
        } catch {
            NSLog("Failed to load coin-clink.wav: %@", String(describing: error))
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
