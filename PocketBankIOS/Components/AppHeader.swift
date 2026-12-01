//
//  AppHeader.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 30/11/26.
//

import SwiftUI

struct AppHeader: View {

    let title: String
    var subtitle: String? = nil
    var icon: String? = nil

    @Binding var selectedProfile: UserProfile

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            HStack(spacing: 8) {

                Text(title)
                    .font(.system(size: 28, weight: .bold))

                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 24))
                }

                profileMenu
            }

            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
            }

            Label(
                "Perfil \(selectedProfile.role.lowercased())",
                systemImage: selectedProfile.icon
            )
            .font(.caption)
            .fontWeight(.medium)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(.white.opacity(0.15), in: Capsule())
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 36)
        .background {
            AppColors.primary
                .ignoresSafeArea(edges: .top)
        }
    }

    // MARK: - Alterar perfil

    private var profileMenu: some View {

        Menu {

            ForEach(UserProfile.allCases) { profile in

                Button {
                    selectedProfile = profile
                } label: {

                    HStack {

                        Label(
                            "\(profile.name) - \(profile.role)",
                            systemImage: profile.icon
                        )

                        if selectedProfile == profile {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }

        } label: {

            HStack(spacing: 5) {

                Image(systemName: "arrow.left.arrow.right")
                    .font(.system(size: 14, weight: .semibold))

                Image(systemName: "chevron.down")
                    .font(.system(size: 10, weight: .semibold))
            }
            .foregroundStyle(.white)
            .padding(10)
            .background(.white.opacity(0.20), in: Capsule())
        }
        .accessibilityLabel("Alterar perfil")
    }
}

#Preview {
    VStack {
        AppHeader(
            title: "Olá, Lucas!",
            subtitle: "Vamos fazer seu dinheiro crescer?",
            icon: "sun.max.fill",
            selectedProfile: .constant(.child)
        )

        Spacer()
    }
}
