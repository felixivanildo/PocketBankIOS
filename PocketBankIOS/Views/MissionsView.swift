//
//  MissionsView.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 02/12/26.
//

import SwiftUI

struct MissionsView: View {

    let viewModel: HomeViewModel

    @State private var selectedFilter: MissionFilter = .pending
    @State private var missionToReject: MissionModel?
    @State private var rejectionReason = ""

    private enum MissionFilter: String, CaseIterable {
        case pending = "Pendentes"
        case completed = "Concluídas"
    }

    private var filteredMissions: [MissionModel] {
        switch selectedFilter {
        case .pending:
            return viewModel.pendingMissions
        case .completed:
            return viewModel.completedMissions
        }
    }
    private var suggestionMissions: [MissionModel] {

        viewModel.missions.filter {

            $0.status == .suggestionPending
        }
    }

    var body: some View {

        ZStack(alignment: .top) {

            Constants.Colors.backGroundGreen
                .ignoresSafeArea()

            VStack(spacing: 0) {

                AppHeader(
                    subtitle: Constants.Strings.missoesPaiSubtitulo
                )

                filterSection

                ScrollView(showsIndicators: false) {

                    VStack(alignment: .leading, spacing: 16) {

                        if selectedFilter == .pending
                            && viewModel.awaitingApprovalCount > 0 {

                            approvalIndicator
                        }
                        
                        if selectedFilter == .pending &&
                                !suggestionMissions.isEmpty {

                                Text("Sugestões do Lucas")
                                    .font(.system(size: 20, weight: .semibold))

                                ForEach(suggestionMissions) { mission in

                                    suggestionCard(mission)
                                }
                            }

                        if filteredMissions.isEmpty {

                            emptyState

                        } else {

                            Text(
                                selectedFilter == .pending
                                    ? "Missões pendentes"
                                    : "Histórico de missões"
                            )
                            .font(.system(size: 20, weight: .semibold))

                            ForEach(filteredMissions) { mission in
                                missionCard(mission)
                            }
                        }

                        informationCard
                    }
                    .padding(20)
                }
            }
        }
        .foregroundStyle(Constants.Colors.textGreenDark)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarVisibility(.visible, for: .navigationBar)
        .toolbarBackground(
            Constants.Colors.calmGreen,
            for: .navigationBar
        )
        .toolbarBackgroundVisibility(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            
            ToolbarItem(placement: .topBarLeading) {

                Text(Constants.Strings.missoesTitulo)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .sharedBackgroundVisibility(.hidden)

            ToolbarItem(placement: .topBarTrailing) {

                NavigationLink {

                    NewMissionView(viewModel: viewModel)

                } label: {

                    Image(systemName: "plus")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                }
                .accessibilityLabel("Nova missão")
            }
        }
        .sheet(item: $missionToReject) { mission in

            rejectionSheet(mission)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
}

// MARK: - Filtros

private extension MissionsView {

    var filterSection: some View {

        Picker("Missões", selection: $selectedFilter) {

            ForEach(MissionFilter.allCases, id: \.self) { filter in

                Text(filter.rawValue)
                    .tag(filter)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Constants.Colors.backGroundGreen)
    }

    var approvalIndicator: some View {

        Label(
            "\(viewModel.awaitingApprovalCount) aguardando aprovação",
            systemImage: "clock"
        )
        .font(.subheadline.weight(.semibold))
        .foregroundStyle(Constants.Colors.backGroundYellowDark)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Constants.Colors.backGroundYellowLight)
        .clipShape(Capsule())
    }
}

// MARK: - Card da missão

private extension MissionsView {

    func missionCard(_ mission: MissionModel) -> some View {

        VStack(alignment: .leading, spacing: 16) {

            HStack(alignment: .top, spacing: 12) {

                Image(systemName: mission.icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(
                        Constants.Colors.backGroundYellowDark
                    )
                    .frame(width: 48, height: 48)
                    .background(
                        Constants.Colors.backGroundYellowLight
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                VStack(alignment: .leading, spacing: 4) {

                    Text(mission.childName)
                        .font(.caption)
                        .foregroundStyle(
                            Constants.Colors.textGreenTitle
                        )

                    Text(mission.title)
                        .font(.headline)

                    Text(viewModel.currency(mission.reward))
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(
                            Constants.Colors.calmGreen
                        )
                }

                Spacer()
            }

            Text(mission.description)
                .font(.subheadline)
                .foregroundStyle(Constants.Colors.textGreenTitle)
            
            Text(
                "Recompensa sugerida: \(viewModel.currency(mission.reward))"
            )
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(
                Constants.Colors.progress
            )


            if let message = mission.submissionMessage {

                Text(message)
                    .font(.subheadline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(Constants.Colors.backGroundGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            missionStatus(mission)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: Constants.Layout.cardCornerRadius
            )
        )
    }

    @ViewBuilder
    func missionStatus(_ mission: MissionModel) -> some View {

        switch mission.status {

        case .awaitingApproval:

            Text("Aguardando aprovação do responsável")
                .font(.caption)
                .foregroundStyle(Constants.Colors.textGreenTitle)

            actionButtons(mission)

        case .pending:

            statusLabel(
                "Aguardando conclusão",
                icon: "clock",
                color: Constants.Colors.backGroundYellowDark,
                background: Constants.Colors.backGroundYellowLight
            )
            
        case .suggestionPending:

            statusLabel(
                "Sugestão enviada",
                icon: "lightbulb.fill",
                color: Constants.Colors.calmGreen,
                background: Constants.Colors.calmGreenLight
            )

        case .approved:

            statusLabel(
                "Missão aprovada",
                icon: "checkmark.circle.fill",
                color: Constants.Colors.progress,
                background: Constants.Colors.calmGreenLight
            )

            Text("+ \(viewModel.currency(mission.reward)) creditados")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Constants.Colors.progress)

        case .rejected:

            statusLabel(
                "Missão rejeitada",
                icon: "xmark.circle.fill",
                color: Constants.Colors.danger,
                background: Constants.Colors.dangerLight
            )

            if let reason = mission.rejectionReason {

                Text("Motivo: \(reason)")
                    .font(.subheadline)
                    .foregroundStyle(
                        Constants.Colors.textGreenTitle
                    )
            }
        }
    }

    func statusLabel(
        _ title: String,
        icon: String,
        color: Color,
        background: Color
    ) -> some View {

        Label(title, systemImage: icon)
            .font(.caption.weight(.semibold))
            .foregroundStyle(color)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(background)
            .clipShape(Capsule())
    }
}

// MARK: - Aprovação e rejeição

private extension MissionsView {

    func actionButtons(_ mission: MissionModel) -> some View {

        HStack(spacing: 12) {

            Button {

                rejectionReason = ""
                missionToReject = mission

            } label: {

                Text("Rejeitar")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Constants.Colors.danger)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Constants.Colors.dangerLight)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)

            Button {

                withAnimation(.easeInOut) {
                    viewModel.approveMission(mission)
                }

            } label: {

                Text("Aprovar")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Constants.Colors.progress)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
        }
    }

    func rejectionSheet(_ mission: MissionModel) -> some View {

        let isValid = !rejectionReason
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty

        return ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                VStack(alignment: .leading, spacing: 6) {

                    Text("Rejeitar missão")
                        .font(.title2.bold())

                    Text("\(mission.childName) • \(mission.title)")
                        .font(.subheadline)
                        .foregroundStyle(
                            Constants.Colors.textGreenTitle
                        )
                }

                Text("Explique o que precisa melhorar *")
                    .font(.subheadline.weight(.semibold))

                TextField(
                    "Escreva uma mensagem para a criança...",
                    text: $rejectionReason,
                    axis: .vertical
                )
                .lineLimit(4...6)
                .padding(16)
                .background(Constants.Colors.backGroundGreen)
                .clipShape(RoundedRectangle(cornerRadius: 14))

                Text("A criança poderá tentar novamente.")
                    .font(.caption)
                    .foregroundStyle(Constants.Colors.textGreenTitle)

                Button {

                    withAnimation(.easeInOut) {

                        viewModel.rejectMission(
                            mission,
                            reason: rejectionReason
                        )

                        missionToReject = nil
                    }

                } label: {

                    Text("Confirmar rejeição")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(
                            isValid
                                ? Constants.Colors.danger
                                : Color.gray.opacity(0.4)
                        )
                        .clipShape(Capsule())
                }
                .disabled(!isValid)

                Button("Cancelar") {
                    missionToReject = nil
                }
                .font(.subheadline)
                .foregroundStyle(Constants.Colors.textGreenTitle)
                .frame(maxWidth: .infinity)
            }
            .padding(24)
        }
        .foregroundStyle(Constants.Colors.textGreenDark)
        .background(.white)
    }
}

// MARK: - Informações

private extension MissionsView {

    var emptyState: some View {

        VStack(spacing: 12) {

            Image(systemName: "checklist")
                .font(.system(size: 42))
                .foregroundStyle(Constants.Colors.calmGreen)

            Text("Nenhuma missão encontrada")
                .font(.headline)

            Text(
                selectedFilter == .pending
                    ? "Não existem missões pendentes."
                    : "As missões aprovadas aparecerão aqui."
            )
            .font(.subheadline)
            .foregroundStyle(Constants.Colors.textGreenTitle)
            .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }

    var informationCard: some View {

        VStack(alignment: .leading, spacing: 6) {

            Label(
                "Área protegida para responsáveis",
                systemImage: "lock.shield"
            )
            .font(.subheadline.weight(.semibold))

            Text("A aprovação libera a recompensa virtual para a criança.")
                .font(.caption)
                .foregroundStyle(Constants.Colors.textGreenTitle)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Constants.Colors.calmGreenLight)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
// MARK: - Sugestões do filho

private extension MissionsView {

    func suggestionCard(
        _ mission: MissionModel
    ) -> some View {

        VStack(
            alignment: .leading,
            spacing: 16
        ) {

            HStack {

                Image(systemName: "lightbulb.fill")
                    .foregroundStyle(
                        Constants.Colors.backGroundYellowDark
                    )

                Text("Sugestão enviada pelo Lucas")
                    .font(.subheadline.weight(.semibold))

                Spacer()
            }

            Text(mission.title)
                .font(.headline)

            Text(mission.description)
                .font(.subheadline)
                .foregroundStyle(
                    Constants.Colors.textGreenTitle
                )
            Text(
                "Recompensa sugerida: \(viewModel.currency(mission.reward))"
            )
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(
                Constants.Colors.progress
            )

            HStack(spacing: 12) {

                Button {

                    withAnimation {

                        viewModel.rejectSuggestion(
                            mission
                        )
                    }

                } label: {

                    Text("Rejeitar")

                        .font(.subheadline.weight(.semibold))

                        .foregroundStyle(
                            Constants.Colors.danger
                        )

                        .frame(maxWidth: .infinity)

                        .padding(.vertical, 14)

                        .background(
                            Constants.Colors.dangerLight
                        )

                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)

                Button {

                    withAnimation {

                        viewModel.approveSuggestion(
                            mission
                        )
                    }

                } label: {

                    Text("Transformar em missão")

                        .font(.subheadline.weight(.semibold))

                        .foregroundStyle(.white)

                        .frame(maxWidth: .infinity)

                        .padding(.vertical, 14)

                        .background(
                            Constants.Colors.progress
                        )

                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(20)
        .background(.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: Constants.Layout.cardCornerRadius
            )
        )
    }
}

#Preview {
    NavigationStack {
        MissionsView(viewModel: HomeViewModel())
    }
    .preferredColorScheme(.light)
}
