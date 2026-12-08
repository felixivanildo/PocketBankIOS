//
//  HomeViewModel.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import Foundation
import Observation

@Observable
final class HomeViewModel {

    private static let balanceStorageKey = "pocketbank.balanceStorage"

    private(set) var home: HomeModel
    private(set) var balanceMovements: [BalanceMovimentationModel]

    init() {
        let savedState = Self.loadBalanceState()
        var initialHome = HomeModel()
        if let savedState {
            initialHome.availableBalance = savedState.availableBalance
        }
        home = initialHome
        balanceMovements = savedState?.movements ?? []
    }

    private(set) var rewards: [RewardModel] = [

        RewardModel(
            name: "Noite de cinema",
            price: 15,
            icon: "star.fill"
        ),

        RewardModel(
            name: "Sorvete especial",
            price: 10,
            icon: "heart.fill"
        ),

        RewardModel(
            name: "1h de videogame",
            price: 12,
            icon: "play.fill"
        ),

        RewardModel(
            name: "Passeio em família",
            price: 25,
            icon: "sun.max.fill"
        )
    ]
    
    // MARK: - Missões
    private(set) var missions: [MissionModel] = [

        MissionModel(
            title: "Arrumar o quarto",
            description: "Guardar os brinquedos e arrumar a cama",
            reward: 5,
            icon: "house",
            status: .awaitingApproval,
            submissionMessage: "Concluí a tarefa!"
        ),

        MissionModel(
            title: "Ler por 20 minutos",
            description: "Ler um livro durante 20 minutos",
            reward: 3,
            category: .studies,
            icon: "book.fill",
            status: .awaitingApproval,
            submissionMessage: "Terminei minha leitura!"
        ),

        MissionModel(
            title: "Organizar os brinquedos",
            description: "Guardar todos os brinquedos",
            reward: 4,
            icon: "star.fill",
            status: .pending
        ),

        MissionModel(
            title: "Ajudar na cozinha",
            description: "Ajudar a organizar a mesa",
            reward: 8,
            icon: "heart.fill",
            status: .approved
        )
    ]
    
    func suggestMission(
        title: String,
        description: String,
        reward: Decimal
    ) {

        missions.append(

            MissionModel(

                title: title,
                description: description,
                reward: reward,
                createdByChild: true,
                category: .other,
                icon: "lightbulb.fill",
                status: .suggestionPending,
                
            )
        )
    }
    
    func approveSuggestion(
        _ mission: MissionModel
    ) {

        guard let index = missions.firstIndex(
            where: { $0.id == mission.id }
        ) else {
            return
        }

        missions[index].status = .pending
    }
    
    func submitMission(
        _ mission: MissionModel,
        message: String
    ) {

        guard let index = missions.firstIndex(
            where: { $0.id == mission.id }
        ) else {
            return
        }

        missions[index].status = .awaitingApproval

        missions[index].submissionMessage = message
    }
    
    func rejectSuggestion(
        _ mission: MissionModel
    ) {

        guard let index = missions.firstIndex(
            where: { $0.id == mission.id }
        ) else {
            return
        }

        missions[index].status = .rejected
    }
    
    var pendingMissions: [MissionModel] {

        missions.filter {

            $0.status == .pending ||
            $0.status == .awaitingApproval
        }
    }

    var completedMissions: [MissionModel] {
        missions.filter { $0.status == .approved }
    }

    var awaitingApprovalCount: Int {
        missions.filter {
            $0.status == .awaitingApproval
        }.count
    }

    var pendingMissionCount: Int {
        pendingMissions.count
    }
    
    func addMission(_ form: MissionFormModel) {

        guard form.isValid else { return }

        missions.append(form.toModel())
    }
    
    func approveMission(_ mission: MissionModel) {

        guard let index = missions.firstIndex(
            where: { $0.id == mission.id }
        ) else {
            return
        }

        guard missions[index].status == .awaitingApproval else {
            return
        }

        missions[index].status = .approved
        missions[index].approvedAt = .now

        home.availableBalance += missions[index].reward
        registerMovement(
            description: "Missão aprovada: \(missions[index].title)",
            operationType: .entrance,
            amount: missions[index].reward
        )
    }
    
    func rejectMission(
        _ mission: MissionModel,
        reason: String
    ) {

        guard let index = missions.firstIndex(
            where: { $0.id == mission.id }
        ) else {
            return
        }

        guard missions[index].status == .awaitingApproval else {
            return
        }

        let message = reason.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !message.isEmpty else { return }

        missions[index].status = .rejected
        missions[index].rejectionReason = message
    }

    // MARK: - Formatação monetária

    func currency(_ value: Decimal) -> String {

        value.formatted(
            .currency(code: "BRL")
            .locale(Locale(identifier: "pt_BR"))
        )
    }

    // MARK: - Validação do resgate

    func canRedeem(_ reward: RewardModel) -> Bool {

        !reward.received &&
        home.availableBalance >= reward.price
    }

    // MARK: - Resgatar prêmio

    func redeemReward(_ reward: RewardModel) {

        guard let index = rewards.firstIndex(
            where: { $0.id == reward.id }
        ) else {
            return
        }

        guard canRedeem(rewards[index]) else {
            return
        }

        let redeemedReward = rewards[index]
        home.availableBalance -= redeemedReward.price

        rewards[index].received = true
        registerMovement(
            description: "Prêmio resgatado: \(redeemedReward.name)",
            operationType: .exit,
            amount: redeemedReward.price
        )
    }
    
    // MARK: - Bingo

    func completeBingoChallenge(
        rewardValue: Decimal?,
        description: String
    ) {

        guard let rewardValue, rewardValue > 0 else {
            return
        }

        home.availableBalance += rewardValue
        registerMovement(
            description: "Desafio concluído: \(description)",
            operationType: .entrance,
            amount: rewardValue
        )
    }
    

    func updateBingoProgress(
        completed: Int
    ) {

        home.completedChallenges = completed
    }

    private func registerMovement(
        description: String,
        operationType: OperationType,
        amount: Decimal
    ) {
        guard amount > 0 else { return }

        let isEntrance = operationType == .entrance
        balanceMovements.insert(
            BalanceMovimentationModel(
                balanceIconName: isEntrance ? "entrance" : "exit",
                operationDescription: description,
                operationType: isEntrance ? "Crédito" : "Débito",
                operationAmount: amount,
                isEntrance: isEntrance
            ),
            at: 0
        )
        saveBalanceState()
    }

    private func saveBalanceState() {
        let state = PersistedBalanceState(
            availableBalance: home.availableBalance,
            movements: balanceMovements
        )

        do {
            let data = try JSONEncoder().encode(state)
            UserDefaults.standard.set(data, forKey: Self.balanceStorageKey)
        } catch {
            NSLog("Falha ao salvar saldo e movimentações: %@", String(describing: error))
        }
    }

    private static func loadBalanceState() -> PersistedBalanceState? {
        guard let data = UserDefaults.standard.data(forKey: balanceStorageKey) else {
            return nil
        }

        do {
            return try JSONDecoder().decode(PersistedBalanceState.self, from: data)
        } catch {
            NSLog("Falha ao carregar saldo e movimentações: %@", String(describing: error))
            return nil
        }
    }

}

private struct PersistedBalanceState: Codable {
    let availableBalance: Decimal
    let movements: [BalanceMovimentationModel]
}
