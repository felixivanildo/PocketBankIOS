//
//  SuggestMissionView.swift
//  PocketBankIOS
//
//  Created by Moraes, Thomas Pozzer on 08/12/26.
//

import SwiftUI

struct SuggestMissionView: View {

    @Environment(\.dismiss)
    private var dismiss

    let viewModel: HomeViewModel

    @State private var title = ""
    @State private var description = ""
    @State private var reward = ""
    
    private var rewardValue: Decimal {

        Decimal(
            string: reward
                .replacingOccurrences(of: ",", with: ".")
        ) ?? 0
    }



    private var isValid: Bool {

        !title.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty

        &&

        !description.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty

        &&

        rewardValue > 0
    }
    var body: some View {

        ScrollView {

            VStack(
                alignment: .leading,
                spacing: 24
            ) {

                Capsule()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 6)
                    .frame(maxWidth: .infinity)

                VStack(
                    alignment: .leading,
                    spacing: 6
                ) {

                    Text("Sugerir uma missão")
                        .font(.title.bold())

                    Text(
                        "Sua ideia será avaliada pelo responsável."
                    )
                    .foregroundStyle(
                        Constants.Colors.textGreenTitle
                    )
                }

                VStack(
                    alignment: .leading,
                    spacing: 8
                ) {

                    Text("Nome da sua ideia")
                        .font(.headline)

                    TextField(
                        "Ex: Ajudar a cuidar das plantas",
                        text: $title
                    )
                    .padding()
                    .background(
                        Constants.Colors.backGroundGreen
                    )
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 16
                        )
                    )
                }

                VStack(
                    alignment: .leading,
                    spacing: 8
                ) {

                    Text("Como você vai fazer?")
                        .font(.headline)

                    TextField(
                        "Conte sua ideia...",
                        text: $description,
                        axis: .vertical
                    )
                    .lineLimit(4...6)
                    .padding()
                    .background(
                        Constants.Colors.backGroundGreen
                    )
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 16
                        )
                    )
                }
                VStack(
                    alignment: .leading,
                    spacing: 8
                ) {

                    Text("Quanto você acha que vale?")
                        .font(.headline)

                    TextField(
                        "Ex: 5,00",
                        text: $reward
                    )
                    .keyboardType(.decimalPad)
                    .padding()
                    .background(
                        Constants.Colors.backGroundGreen
                    )
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 16
                        )
                    )
                }

                VStack(
                    alignment: .leading,
                    spacing: 6
                ) {

                    Text(
                        "O responsável decide se cria a missão"
                    )
                    .font(.headline)

                    Text(
                        "e define a recompensa."
                    )
                    .foregroundStyle(
                        Constants.Colors.textGreenTitle
                    )
                }
                .padding()
                .frame(maxWidth: .infinity,
                       alignment: .leading)
                .background(
                    Constants.Colors.calmGreenLight
                )
                .clipShape(
                    RoundedRectangle(
                        cornerRadius: 16
                    )
                )

                Button {

                    viewModel.suggestMission(
                        title: title,
                        description: description,
                        reward: rewardValue

                    )

                    dismiss()

                } label: {

                    Text("Enviar sugestão")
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
                .disabled(!isValid)

                Button("Cancelar") {

                    dismiss()
                }
                .frame(maxWidth: .infinity)
                .foregroundStyle(
                    Constants.Colors.calmGreen
                )
            }
            .padding(24)
        }
        .background(.white)
    }
}

#Preview {

    SuggestMissionView(
        viewModel: HomeViewModel()
    )
}
