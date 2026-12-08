//
//  ChildMissionsView.swift
//  PocketBankIOS
//
//  Created by Moraes, Thomas Pozzer on 08/12/26.
//

import SwiftUI

struct ChildMissionsView: View {

    let viewModel: HomeViewModel

    @State private var selectedMission: MissionModel?
    @State private var showSuggestMission = false

    private var availableMissions: [MissionModel] {

        viewModel.missions.filter {

            $0.status == .pending
        }
    }

    private var awaitingApprovalMissions: [MissionModel] {

        viewModel.missions.filter {

            $0.status == .awaitingApproval
        }
    }

    var body: some View {

        ZStack(alignment: .top) {

            Constants.Colors.backGroundGreen
                .ignoresSafeArea()

            VStack(spacing: 0) {

                AppHeader(
                    title: "Minhas Missões",
                    subtitle: "Conclua tarefas e ganhe recompensas"
                )

                ScrollView(showsIndicators: false) {

                    VStack(
                        alignment: .leading,
                        spacing: 20
                    ) {

                        statsSection

                        Text("Para fazer")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(
                                Constants.Colors.textGreenDark
                            )

                        ForEach(availableMissions) { mission in

                            availableMissionCard(
                                mission
                            )
                        }

                        suggestMissionCard

                        Text("Aguardando aprovação")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(
                                Constants.Colors.textGreenDark
                            )

                        ForEach(awaitingApprovalMissions) { mission in

                            awaitingApprovalCard(
                                mission
                            )
                        }
                    }
                    .padding(20)
                }
            }
        }
        .sheet(item: $selectedMission) { mission in

            MissionCompletionView(
                viewModel: viewModel,
                mission: mission
            )
        }
        .sheet(isPresented: $showSuggestMission) {

            SuggestMissionView(
                viewModel: viewModel
            )
        }
    }
}

// MARK: - Indicadores

private extension ChildMissionsView {

    var statsSection: some View {

        HStack(spacing: 12) {

            statCard(
                title: "\(availableMissions.count) disponíveis",
                background: Constants.Colors.calmGreenLight,
                textColor: Constants.Colors.calmGreen
            )

            statCard(
                title: "\(awaitingApprovalMissions.count) aguardando aprovação",
                background: Constants.Colors.backGroundYellowLight,
                textColor: Constants.Colors.backGroundYellowDark
            )
        }
    }

    func statCard(
        title: String,
        background: Color,
        textColor: Color
    ) -> some View {

        Text(title)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(textColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(background)
            .clipShape(Capsule())
    }
}

// MARK: - Missão disponível

private extension ChildMissionsView {

    func availableMissionCard(
        _ mission: MissionModel
    ) -> some View {

        Button {

            selectedMission = mission

        } label: {

            HStack(spacing: 14) {

                Image(systemName: mission.icon)
                    .font(.system(size: 20))
                    .foregroundStyle(
                        Constants.Colors.backGroundYellowDark
                    )
                    .frame(width: 52, height: 52)
                    .background(
                        Constants.Colors.backGroundYellowLight
                    )
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 16
                        )
                    )

                VStack(
                    alignment: .leading,
                    spacing: 4
                ) {

                    Text(mission.title)
                        .font(.headline)

                    Text(
                        mission.category.rawValue
                    )
                    .font(.subheadline)
                    .foregroundStyle(
                        Constants.Colors.textGreenTitle
                    )

                    Text(
                        "+ \(viewModel.currency(mission.reward))"
                    )
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(
                        Constants.Colors.progress
                    )
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundStyle(
                        Constants.Colors.calmGreen
                    )
            }
            .padding(18)
            .background(.white)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 20
                )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Aguardando aprovação

private extension ChildMissionsView {

    func awaitingApprovalCard(
        _ mission: MissionModel
    ) -> some View {

        HStack {

            VStack(
                alignment: .leading,
                spacing: 4
            ) {

                Text(mission.title)
                    .font(.headline)

                Text(
                    "Sem crédito até a aprovação"
                )
                .font(.caption)
                .foregroundStyle(
                    Constants.Colors.textGreenTitle
                )
            }

            Spacer()

            Text("EM ANÁLISE")
                .font(.caption.weight(.bold))
                .foregroundStyle(
                    Constants.Colors.backGroundYellowDark
                )
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    Constants.Colors.backGroundYellowLight
                )
                .clipShape(Capsule())
        }
        .padding(18)
        .background(.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 20
            )
        )
    }
}

// MARK: - Sugerir missão

private extension ChildMissionsView {

    var suggestMissionCard: some View {

        VStack(
            alignment: .leading,
            spacing: 8
        ) {

            Text("Tem uma ideia de missão?")
                .font(.headline)

            Text(
                "Envie sua sugestão ao responsável."
            )
            .font(.subheadline)

            Button {

                showSuggestMission = true

            } label: {

                Text("Sugerir missão")
                    .fontWeight(.semibold)
            }
        }
        .foregroundStyle(
            Constants.Colors.textGreenDark
        )
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .padding(20)
        .background(
            Constants.Colors.calmGreenLight
        )
        .clipShape(
            RoundedRectangle(
                cornerRadius: 20
            )
        )
    }
}

#Preview {

    NavigationStack {

        ChildMissionsView(
            viewModel: HomeViewModel()
        )
    }
}
