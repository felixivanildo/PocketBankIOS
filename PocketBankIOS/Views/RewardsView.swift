//
//  RewardsView.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import SwiftUI

struct RewardsView: View {

    let viewModel: HomeViewModel

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {

        ZStack(alignment: .top) {
            
            Constants.Colors.backGroundGreen
                .ignoresSafeArea()

            // Preenche o topo, incluindo a Dynamic Island
            Constants.Colors.calmGreen
                .frame(height: 120)
                .ignoresSafeArea(edges: .top)

            ScrollView(showsIndicators: false) {

                VStack(spacing: 0) {

                    AppHeader(
                        subtitle: Constants.Strings.premiosSubTitulo
                    )
                    
                    VStack(alignment: .leading, spacing: 24) {

                        BalanceCard(
                            balance: viewModel.currency(
                                viewModel.home.availableBalance
                            ),
                            investedAmount: viewModel.currency(
                                viewModel.totalInvestedAmount
                            ),
                            showIcon: false
                        )

                        Text("Escolha seu prêmio")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Constants.Colors.textGreenDark)

                        LazyVGrid(columns: columns, spacing: 16) {

                            ForEach(viewModel.rewards) { reward in

                                rewardCard(reward)
                            }
                        }

                        informationCard
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, -16)
                    .padding(.bottom, 24)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarVisibility(.visible, for: .navigationBar)
        .toolbarBackground(Constants.Colors.calmGreen, for: .navigationBar)
        .toolbarBackgroundVisibility(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text(Constants.Strings.premiosTitulo)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .sharedBackgroundVisibility(.hidden)
        }
    }

    // MARK: - Card de prêmio

    private func rewardCard(
        _ reward: RewardModel
    ) -> some View {
        RewardCard(
            reward: reward,
            canRedeem: viewModel.canRedeem(reward),
            formattedPrice: viewModel.currency(reward.price)
        ) {
            viewModel.redeemReward(reward)
        }
    }

    private var informationCard: some View {

        VStack(alignment: .leading, spacing: 6) {

            Text("Cada conquista merece uma recompensa!")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(Constants.Colors.textGreenDark)

            Text("O valor do prêmio será descontado do seu saldo.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            .white,
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}

private struct RewardCard: View {
    let reward: RewardModel
    let canRedeem: Bool
    let formattedPrice: String
    let onRequest: () -> Void

    @State private var animationTrigger = 0
    @State private var coinSoundPlayer = CoinSoundPlayer()

    private let symbolFlights: [(x: CGFloat, y: CGFloat, delay: Double)] = [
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
            ForEach(symbolFlights.indices, id: \.self) { index in
                let flight = symbolFlights[index]

                Image(systemName: reward.icon)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Constants.Colors.backGroundYellowDark)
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

            VStack(spacing: 12) {
                Image(systemName: reward.icon)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(Constants.Colors.backGroundYellowDark)
                    .frame(width: 54, height: 54)
                    .background(
                        Constants.Colors.backGroundYellowLight,
                        in: RoundedRectangle(cornerRadius: 18)
                    )

                Text(reward.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Constants.Colors.textGreenDark)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .frame(height: 40)

                Text(formattedPrice)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(Constants.Colors.calmGreen)

                Button {
                    guard canRedeem else { return }
                    withAnimation(.easeInOut(duration: 0.3)) {
                        onRequest()
                    }
                    animationTrigger += 1
                } label: {
                    HStack(spacing: 6) {
                        if reward.received {
                            Image(systemName: "checkmark")
                        }

                        Text(reward.received ? "Recebido" : "Solicitar")
                    }
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(
                        canRedeem
                            ? Constants.Colors.textGreenDark
                            : Color.gray
                    )
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        canRedeem
                            ? Constants.Colors.backGroundYellow
                            : Color.gray.opacity(0.15),
                        in: Capsule()
                    )
                }
                .buttonStyle(.plain)
                .disabled(!canRedeem)
            }
            .padding(16)
            .frame(maxWidth: .infinity)
            .background(
                .white,
                in: RoundedRectangle(cornerRadius: 20)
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

#Preview {
    RewardsView(viewModel: HomeViewModel())
}
