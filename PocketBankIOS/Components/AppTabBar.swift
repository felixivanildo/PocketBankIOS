//
//  AppTabBar.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 30/11/26.
//

import SwiftUI

enum AppTab {

    case home
    case bingo
    case savings
}

struct AppTabBar: View {

    @State private var selectedTab: AppTab = .home

    @State private var selectedProfile: UserProfile = .child

    @State private var viewModel = HomeViewModel()
    
    @State private var savingsViewModel = SavingsViewModel()
    
    @State private var balanceViewModel = BalanceMovimentationViewModel()
    
    @State private var investmentViewModel = InvestmentTypeViewModel()

    var body: some View {

        TabView(selection: $selectedTab) {

            Tab(
                "Início",
                systemImage: "house",
                value: AppTab.home
            ) {

                NavigationStack {

                    HomeView(
                        viewModel: viewModel,
                        selectedTab: $selectedTab,
                        selectedProfile: $selectedProfile
                    )
                    .toolbarVisibility(
                        .hidden,
                        for: .navigationBar
                    )
                }
            }

            if selectedProfile == .child {
                Tab(
                    "Bingo",
                    systemImage: "square.grid.3x3",
                    value: AppTab.bingo
                ) {
                    
                    NavigationStack {
                        
                        BingoView(
                            viewModel: viewModel
                        )
                        .toolbarVisibility(
                            .hidden,
                            for: .navigationBar
                        )
                    }
                }
            }
                
            Tab(
                "Cofrinho",
                systemImage: "banknote",
                value: AppTab.savings
            ) {
                
                SavingsView(
                    viewModel: savingsViewModel,
                    balanceModel: balanceViewModel,
                    investmentModel: investmentViewModel,
                    selectedTab: $selectedTab,
                    selectedProfile: $selectedProfile
                )
            }
            
        }
        .tint(Constants.Colors.calmGreen)
        .tabBarMinimizeBehavior(.never)
        .preferredColorScheme(.light)
    }
}

#Preview {
    AppTabBar()
}
