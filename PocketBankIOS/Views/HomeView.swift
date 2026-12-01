//
//  HomeView.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import SwiftUI

struct HomeView: View {
    
    @State private var viewModel = HomeViewModel()
    @State private var showRewards = false

    @Binding var selectedTab: AppTab
    @Binding var selectedProfile: UserProfile

    var body: some View {

        ZStack(alignment: .top) {

            AppColors.background
                .ignoresSafeArea()

            // Preenche o topo, incluindo a Dynamic Island
            AppColors.primary
                .frame(height: 120)
                .ignoresSafeArea(edges: .top)

            ScrollView(showsIndicators: false) {

                VStack(spacing: 0) {

                    AppHeader(
                        title: "Olá, \(selectedProfile.name)!",
                        subtitle: selectedProfile.subtitle,
                        icon: "sun.max.fill",
                        selectedProfile: $selectedProfile
                    )

                    VStack(alignment: .leading, spacing: 20) {

                        balanceCard

                        summarySection

                        progressSection

                        quickAccessSection
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, -16)
                    .padding(.bottom, 24)
                }
            }
        }
        .sheet(isPresented: $showRewards) {
            Text("Prêmios")
                .presentationDetents([.medium, .large])
        }
    }

    // MARK: - Saldo disponível

    private var balanceCard: some View {

        VStack(alignment: .leading, spacing: 16) {

            HStack(alignment: .top) {

                VStack(alignment: .leading, spacing: 6) {

                    Text(
                        selectedProfile == .child
                            ? "SALDO DISPONÍVEL"
                            : "SALDO DISPONÍVEL DO LUCAS"
                    )
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(viewModel.currency(
                        viewModel.home.availableBalance
                    ))
                    .font(.system(size: 34, weight: .bold))
                }

                Spacer()

                cardIcon("dollarsign", yellow: true)
            }

            Text("No cofrinho: \(viewModel.currency(viewModel.home.savingsBalance))")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white, in: RoundedRectangle(cornerRadius: 22))
        .foregroundStyle(AppColors.textPrimary)
    }

    // MARK: - Seu resumo

    private var summarySection: some View {

        VStack(alignment: .leading, spacing: 12) {

            sectionTitle(
                selectedProfile == .child
                    ? "Seu resumo"
                    : "Resumo"
            )

            HStack(spacing: 12) {

                summaryCard(
                    title: "MISSÕES",
                    value: "\(viewModel.home.pendingMissions) pendentes",
                    action: "Ver missões"
                ) {
                    selectedTab = .bingo
                }

                summaryCard(
                    title: "COFRINHO",
                    value: viewModel.currency(
                        viewModel.home.savingsBalance
                    ),
                    action: "Ver extrato"
                ) {
                    selectedTab = .savings
                }
            }
        }
    }

    private func summaryCard(
        title: String,
        value: String,
        action: String,
        onTap: @escaping () -> Void
    ) -> some View {

        Button(action: onTap) {

            VStack(alignment: .leading, spacing: 10) {

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(AppColors.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                Text(action)
                    .font(.subheadline)
                    .foregroundStyle(AppColors.primary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white, in: RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
    }

    // MARK: - Seu progresso

    private var progressSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            sectionTitle(
                selectedProfile == .child
                    ? "Seu progresso"
                    : "Progresso"
            )

            VStack(alignment: .leading, spacing: 16) {

                HStack(spacing: 12) {

                    cardIcon("square.grid.3x3")

                    VStack(alignment: .leading, spacing: 4) {

                        Text("Resumo do bingo")
                            .font(.headline)

                        Text("\(viewModel.home.completedChallenges) de \(viewModel.home.totalChallenges) desafios concluídos")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()
                }

                ProgressView(value: viewModel.home.progress)
                    .tint(AppColors.progress)

                VStack(alignment: .leading, spacing: 6) {

                    Text("Objetivo final: completar a cartela")
                        .font(.subheadline)

                    Text("Recompensa: \(viewModel.home.reward)")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.primary)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white, in: RoundedRectangle(cornerRadius: 20))
            .foregroundStyle(AppColors.textPrimary)
        }
    }

    // MARK: - Acessos rápidos

    private var quickAccessSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            sectionTitle("Acessos rápidos")

            VStack(alignment: .leading, spacing: 20) {

                Button {
                    showRewards = true
                } label: {

                    HStack(spacing: 12) {

                        cardIcon("star.fill", yellow: true)

                        VStack(alignment: .leading, spacing: 4) {

                            Text("Prêmios")
                                .font(.headline)
                                .foregroundStyle(AppColors.textPrimary)

                            Text("Escolha algo especial")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .buttonStyle(.plain)

                Text("Cada missão é um passo para seu objetivo!")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white, in: RoundedRectangle(cornerRadius: 20))
        }
    }

    // MARK: - Helpers

    private func sectionTitle(_ title: String) -> some View {

        Text(title)
            .font(.system(size: 20, weight: .semibold))
            .foregroundStyle(AppColors.textPrimary)
    }

    private func cardIcon(
        _ icon: String,
        yellow: Bool = false
    ) -> some View {

        Image(systemName: icon)
            .font(.system(size: 22, weight: .semibold))
            .foregroundStyle(
                yellow ? AppColors.yellowDark : AppColors.primary
            )
            .frame(width: 46, height: 46)
            .background(
                yellow ? AppColors.yellowLight : AppColors.greenLight,
                in: RoundedRectangle(cornerRadius: 14)
            )
    }
}

#Preview {
    HomeView(
        selectedTab: .constant(.home),
        selectedProfile: .constant(.child)
    )
}
