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

    @AppStorage("selectedProfile")
    private var selectedProfile: UserProfile = .child

    var body: some View {

        TabView(selection: $selectedTab) {

            Tab(
                "Início",
                systemImage: "house",
                value: AppTab.home
            ) {
                HomeView(
                    selectedTab: $selectedTab,
                    selectedProfile: $selectedProfile
                )
            }

            Tab(
                "Bingo",
                systemImage: "square.grid.3x3",
                value: AppTab.bingo
            ) {
                Text("Bingo")
            }

            Tab(
                "Cofrinho",
                systemImage: "banknote",
                value: AppTab.savings
            ) {
                Text("Cofrinho")
            }
        }
        .tint(AppColors.primary)
        .tabBarMinimizeBehavior(.never)
        .preferredColorScheme(.light)
    }
}

#Preview {
    AppTabBar()
}
