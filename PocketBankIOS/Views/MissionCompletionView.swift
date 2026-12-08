//
//  MissionCompletionView.swift
//  PocketBankIOS
//
//  Created by Moraes, Thomas Pozzer on 08/12/26.
//

import SwiftUI

struct MissionCompletionView: View {

    @Environment(\.dismiss)
    private var dismiss

    let viewModel: HomeViewModel

    let mission: MissionModel

    @State private var completionMessage = ""

    private var isValid: Bool {

        !completionMessage
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
    }

    var body: some View {

        ScrollView {

            VStack(
                alignment: .leading,
                spacing: 24
            ) {

                handle

                headerSection

                rewardSection

                missionSection

                completionSection

                footerSection

                actionButton

                cancelButton
            }
            .padding(24)
        }
        .background(.white)
    }
}

// MARK: - Header

private extension MissionCompletionView {

    var handle: some View {

        Capsule()
            .fill(Color.gray.opacity(0.3))
            .frame(width: 60, height: 6)
            .frame(maxWidth: .infinity)
    }

    var headerSection: some View {

        VStack(
            alignment: .leading,
            spacing: 8
        ) {

            Text(mission.title)
                .font(.system(
                    size: 34,
                    weight: .bold
                ))
                .foregroundStyle(
                    Constants.Colors.textGreenDark
                )

            Text("Missão criada pelo responsável")
                .font(.subheadline)
                .foregroundStyle(
                    Constants.Colors.textGreenTitle
                )
        }
    }
}

// MARK: - Recompensa

private extension MissionCompletionView {

    var rewardSection: some View {

        Text(
            "+ \(viewModel.currency(mission.reward))"
        )
        .font(.headline)
        .foregroundStyle(
            Constants.Colors.progress
        )
        .padding(.horizontal, 18)
        .padding(.vertical, 10)
        .background(
            Constants.Colors.calmGreenLight
        )
        .clipShape(Capsule())
    }
}

// MARK: - O que fazer

private extension MissionCompletionView {

    var missionSection: some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            Text("O que fazer")
                .font(.headline)

            Text(mission.description)
                .foregroundStyle(
                    Constants.Colors.textGreenTitle
                )
        }
    }
}

// MARK: - Como foi

private extension MissionCompletionView {

    var completionSection: some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            Text("Conte como foi")
                .font(.headline)

            TextField(
                "Ex.: Terminei e organizei tudo!",
                text: $completionMessage,
                axis: .vertical
            )
            .lineLimit(4...6)
            .padding(16)
            .background(
                Constants.Colors.backGroundGreen
            )
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 16
                )
            )
        }
    }
}

// MARK: - Rodapé

private extension MissionCompletionView {

    var footerSection: some View {

        Text(
            "O valor só entra no saldo após a aprovação."
        )
        .font(.footnote)
        .foregroundStyle(
            Constants.Colors.textGreenTitle
        )
    }
}

// MARK: - Botões

private extension MissionCompletionView {

    var actionButton: some View {

        Button {

            viewModel.submitMission(
                mission,
                message: completionMessage
            )

            dismiss()

        } label: {

            Text("Enviar para aprovação")
                .font(.headline)
                .foregroundStyle(
                    Constants.Colors.textGreenDark
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(
                    isValid
                    ? Constants.Colors.backGroundYellow
                    : Color.gray.opacity(0.2)
                )
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .disabled(!isValid)
    }

    var cancelButton: some View {

        Button("Cancelar") {

            dismiss()
        }
        .font(.headline)
        .foregroundStyle(
            Constants.Colors.calmGreen
        )
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Preview

#Preview {

    MissionCompletionView(
        viewModel: HomeViewModel(),
        mission: MissionModel(
            title: "Arrumar o quarto",
            description: "Guardar os brinquedos e arrumar a cama",
            reward: 5
        )
    )
}
