//
//  HomeView.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import SwiftUI

struct HomeView: View {
    
    let viewModel: HomeViewModel
    
    @Binding var selectedTab: AppTab
    @Binding var selectedProfile: UserProfile
    
    @State private var showMissions = false
    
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
                        title: "Olá, \(selectedProfile.name)!",
                        subtitle: selectedProfile.subtitle,
                        icon: "sun.max.fill",
                        selectedProfile: $selectedProfile
                    )
                    
                    VStack(alignment: .leading, spacing: 20) {
                        
                        balanceCard
                        
                        summarySection
                        
                        progressSection
                        
                        if selectedProfile == .child {
                            
                            quickAccessSection
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, -16)
                    .padding(.bottom, 24)
                }
            }
        }
        .navigationDestination(
            isPresented: $showMissions
        ) {

            if selectedProfile == .parent {

                MissionsView(
                    viewModel: viewModel
                )

            } else {

                ChildMissionsView(
                    viewModel: viewModel
                )
            }
        }
    }
    
    // MARK: - Saldo disponível
    
    private var balanceCard: some View {
        
        BalanceCard(
            balance: viewModel.currency(
                viewModel.home.availableBalance
            ),
            investedAmount: viewModel.currency(
                viewModel.totalInvestedAmount
            ),
            conversionBalance: viewModel.home.availableBalance
        )
    }
    
    // MARK: - Seu resumo
    
    private var summarySection: some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            sectionTitle("Seu resumo")
            
            HStack(spacing: 12) {
                
                summaryCard(
                    title: "MISSÕES",
                    value: "\(viewModel.pendingMissionCount) pendentes",
                    action: selectedProfile == .parent
                    ? "Gerenciar missões"
                    : "Ver missões",
                    onTap: {
            
                            showMissions = true
                        
                    }
                )
                
                summaryCard(
                    title: "COFRINHO",
                    value: viewModel.currency(
                        viewModel.home.savingsBalance
                    ),
                    action: "Ver extrato",
                    onTap: {
                        selectedTab = .savings
                    }
                )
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
                    .foregroundStyle(Constants.Colors.textGreenDark)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                
                Text(action)
                    .font(.subheadline)
                    .foregroundStyle(Constants.Colors.calmGreen)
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
            
            Button{
                selectedTab = .bingo
            }label: {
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
                        .tint(Constants.Colors.progress)
                    
                    VStack(alignment: .leading, spacing: 6) {
                        
                        Text("Objetivo final: completar a cartela")
                            .font(.subheadline)
                        
                        Text("Recompensa: \(viewModel.home.reward)")
                            .font(.subheadline)
                            .foregroundStyle(Constants.Colors.calmGreen)
                    }
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white, in: RoundedRectangle(cornerRadius: 20))
                .foregroundStyle(Constants.Colors.textGreenDark)
            }.buttonStyle(.plain) // Evita que os textos fiquem azuis por padrão

        }
    }
    
    // MARK: - Acessos rápidos
    
    private var quickAccessSection: some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            sectionTitle("Acessos rápidos")
            
            VStack(alignment: .leading, spacing: 20) {
                
                NavigationLink {
                    
                    if selectedProfile == .child {
                        
                        RewardsView(viewModel: viewModel)
                    }
                    
                } label: {
                    
                    HStack(spacing: 12) {
                        
                        cardIcon("star.fill", yellow: true)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            
                            Text("Prêmios")
                                .font(.headline)
                                .foregroundStyle(Constants.Colors.textGreenDark)
                            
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
            .background(
                .white,
                in: RoundedRectangle(cornerRadius: 20)
            )
        }
    }
    
    // MARK: - Helpers
    
    private func sectionTitle(_ title: String) -> some View {
        
        Text(title)
            .font(.system(size: 20, weight: .semibold))
            .foregroundStyle(Constants.Colors.textGreenDark)
    }
    
    private func cardIcon(
        _ icon: String,
        yellow: Bool = false
    ) -> some View {
        
        Image(systemName: icon)
            .font(.system(size: 22, weight: .semibold))
            .foregroundStyle(
                yellow ? Constants.Colors.backGroundYellowDark : Constants.Colors.calmGreen
            )
            .frame(width: 46, height: 46)
            .background(
                yellow ? Constants.Colors.backGroundYellowLight : Constants.Colors.calmGreenLight,
                in: RoundedRectangle(cornerRadius: 14)
            )
    }
}

#Preview {
    NavigationStack {
        HomeView(
            viewModel: HomeViewModel(),
            selectedTab: .constant(.home),
            selectedProfile: .constant(.child)
        )
    }
}
