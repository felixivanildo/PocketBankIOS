//
//  AppHeader.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 30/11/26.
//

import SwiftUI

struct AppHeader: View {
    

    var title: String? = nil

    var subtitle: String? = nil
    var icon: String? = nil
    var onBack: (() -> Void)? = nil

    var selectedProfile: Binding<UserProfile>? = nil

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            if let title {

                HStack(spacing: 8) {

                    Text(title)
                        .font(.system(size: 28, weight: .bold))

                    if let icon {
                        Image(systemName: icon)
                            .font(.system(size: 24))
                    }

                    if let selectedProfile {
                        profileMenu(selectedProfile)
                    }
                }
            }

            if let subtitle {

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
            }

            if let selectedProfile {

                Label(
                    "Perfil \(selectedProfile.wrappedValue.role.lowercased())",
                    systemImage: selectedProfile.wrappedValue.icon
                )
                .font(.caption)
                .fontWeight(.medium)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(
                    .white.opacity(0.15),
                    in: Capsule()
                )
            }
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.top, title == nil ? 0 : 12)
        .padding(.bottom, 36)
        .background {

            Constants.Colors.calmGreen
                .ignoresSafeArea(edges: .top)
        }
    }

    // MARK: - Alterar perfil

    private func profileMenu(
        _ profile: Binding<UserProfile>
    ) -> some View {

        Menu {

            Picker("Alterar perfil", selection: profile) {

                ForEach(UserProfile.allCases) { item in

                    Label(
                        "\(item.name) - \(item.role)",
                        systemImage: item.icon
                    )
                    .tag(item)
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
            .background(
                .white.opacity(0.20),
                in: Capsule()
            )
        }
        .accessibilityLabel("Alterar perfil")
    }
}
