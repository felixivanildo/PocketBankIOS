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

            Text(viewModel.currency(reward.price))
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(Constants.Colors.calmGreen)

            Button {

                withAnimation(.easeInOut(duration: 0.3)) {

                    viewModel.redeemReward(reward)
                }

            } label: {

                HStack(spacing: 6) {

                    if reward.received {

                        Image(systemName: "checkmark")
                    }

                    Text(
                        reward.received
                            ? "Recebido"
                            : "Solicitar"
                    )
                }
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(
                    viewModel.canRedeem(reward)
                        ? Constants.Colors.textGreenDark
                        : Color.gray
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    viewModel.canRedeem(reward)
                        ? Constants.Colors.backGroundYellow
                        : Color.gray.opacity(0.15),
                    in: Capsule()
                )
            }
            .buttonStyle(.plain)
            .disabled(!viewModel.canRedeem(reward))
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(
            .white,
            in: RoundedRectangle(cornerRadius: 20)
        )
    }

    // MARK: - Informações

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

#Preview {
    RewardsView(viewModel: HomeViewModel())
}
