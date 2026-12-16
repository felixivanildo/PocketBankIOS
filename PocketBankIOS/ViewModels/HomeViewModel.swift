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

    @ObservationIgnored
    private let storage: any PocketBankStorageProtocol

    private(set) var home: HomeModel
    private(set) var missions: [MissionModel]
    private(set) var rewards: [RewardModel]
    private(set) var bingoChallenges: [BingoItem]
    private(set) var balanceMovements: [BalanceMovimentationModel]
    private(set) var investments: [InvestmentRecordModel]

    init(storage: any PocketBankStorageProtocol = UserDefaultsPocketBankStorage()) {
        self.storage = storage
        let defaults = Self.defaultStorageState()
        let state = storage.load() ?? defaults
        home = state.home
        missions = state.missions.isEmpty ? defaults.missions : state.missions
        rewards = state.rewards.isEmpty ? defaults.rewards : state.rewards
        bingoChallenges = state.bingoChallenges.isEmpty
            ? defaults.bingoChallenges
            : state.bingoChallenges
        balanceMovements = state.movements
        investments = state.investments
        refreshMaturedInvestments()
    }

    private static func defaultStorageState() -> PocketBankStorageState {
        PocketBankStorageState(
            home: HomeModel(),
            missions: [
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
            ],
            rewards: [
                RewardModel(name: "Noite de cinema", price: 15, icon: "star.fill"),
                RewardModel(name: "Sorvete especial", price: 10, icon: "heart.fill"),
                RewardModel(name: "1h de videogame", price: 12, icon: "play.fill"),
                RewardModel(name: "Passeio em família", price: 25, icon: "sun.max.fill")
            ],
            bingoChallenges: Self.defaultBingoChallenges(),
            movements: [],
            investments: []
        )
    }

    private static func defaultBingoChallenges() -> [BingoItem] {
        [
            BingoItem(id: 1, task: "Varrer a casa", reward: "R$ 2,00", rewardValue: 2, completed: false),
            BingoItem(id: 2, task: "Arrumar a cama", reward: "R$ 3,00", rewardValue: 3, completed: false),
            BingoItem(id: 3, task: "Guardar brinquedos", reward: "15 min de videogame", rewardValue: nil, completed: false),
            BingoItem(id: 4, task: "Lavar a louça", reward: "R$ 5,00", rewardValue: 5, completed: false),
            BingoItem(id: 5, task: "Ajudar na cozinha", reward: "Sorvete especial", rewardValue: nil, completed: false),
            BingoItem(id: 6, task: "Regar as plantas", reward: "R$ 2,00", rewardValue: 2, completed: false),
            BingoItem(id: 7, task: "Dar comida ao pet", reward: "Escolher o filme", rewardValue: nil, completed: false),
            BingoItem(id: 8, task: "Organizar mochila", reward: "R$ 3,00", rewardValue: 3, completed: false),
            BingoItem(id: 9, task: "Separar roupas", reward: "Passeio no parque", rewardValue: nil, completed: false)
        ]
    }
    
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
        persistState()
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
        persistState()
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
        persistState()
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
        persistState()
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

    var totalInvestedAmount: Decimal {
        investments.reduce(Decimal.zero) {
            $0 + $1.investedAmount
        }
    }

    func projectedInvestmentEarningsByDay(
        through dayCount: Int,
        asOf date: Date = .now,
        fallbackDailyRates: [String: Decimal] = [:]
    ) -> [Int: Decimal] {
        let principal = investments.reduce(Decimal.zero) {
            $0 + $1.investedAmount
        }
        var projectedValues = investments.map(\.investedAmount)
        var projections: [Int: Decimal] = [0: .zero]

        guard dayCount > 0 else { return projections }

        let calendar = Calendar.current
        for day in 1...dayCount {
            guard let projectionDate = calendar.date(
                byAdding: .day,
                value: day,
                to: date
            ) else {
                continue
            }

            var totalProjectedValue = Decimal.zero
            for index in investments.indices {
                let investment = investments[index]
                let dailyRate = investment.dailyReturnRatePercent
                    ?? fallbackDailyRates[investment.investmentAcronym.uppercased()]
                if shouldAccrueReturn(for: investment, on: projectionDate),
                   let dailyRate {
                    projectedValues[index] *= 1 + dailyRate / 100
                }
                totalProjectedValue += projectedValues[index]
            }
            projections[day] = roundedToCents(totalProjectedValue - principal)
        }
        return projections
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
        persistState()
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
        persistState()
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

    @discardableResult
    func invest(
        amount: Decimal,
        in investment: InvestmentTypeModel,
        dailyReturnRatePercent: Decimal? = nil
    ) -> Bool {
        guard amount > 0, home.availableBalance >= amount else {
            return false
        }

        let name = [
            investment.investmentName,
            investment.investmentAcronym
        ]
        .compactMap {
            $0?.trimmingCharacters(in: .whitespacesAndNewlines)
        }
        .first { !$0.isEmpty }
        guard let name, !name.isEmpty else { return false }
        let acronym = investment.investmentAcronym
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .flatMap { $0.isEmpty ? nil : $0 }
            ?? name
        
        home.availableBalance -= amount
        let investmentRecord = InvestmentRecordModel(
            investmentName: name,
            investmentAcronym: acronym,
            investedAmount: amount,
            liquidityRule: investment.investmentLiquidity,
            dailyReturnRatePercent: dailyReturnRatePercent
        )
        investments.insert(investmentRecord, at: 0)
        registerMovement(
            description: "Aplicação em \(name)",
            operationType: .exit,
            amount: amount,
            relatedInvestmentID: investmentRecord.id
        )
        return true
    }

    func refreshMaturedInvestments(asOf date: Date = .now) {
        let maturedIndices = investments.indices.filter {
            investments[$0].returnedAt == nil &&
                investments[$0].maturityDate <= date
        }
        guard !maturedIndices.isEmpty else { return }

        for index in maturedIndices {
            let investment = investments[index]
            let returnedAmount = investment.investedAmount
                + investmentEarning(for: investment)
            investments[index].returnedAt = date
            home.availableBalance += returnedAmount
            appendMovement(
                description: "Resgate de investimento: \(investment.investmentName)",
                operationType: .entrance,
                amount: returnedAmount,
                relatedInvestmentID: investment.id
            )
        }
        persistState()
    }

    private func investmentEarning(
        for investment: InvestmentRecordModel
    ) -> Decimal {
        guard shouldAccrueReturn(
            for: investment,
            on: investment.maturityDate
        ), let dailyRate = investment.dailyReturnRatePercent else {
            return .zero
        }
        return roundedToCents(
            investment.investedAmount * dailyRate / 100
        )
    }

    private func shouldAccrueReturn(
        for investment: InvestmentRecordModel,
        on date: Date
    ) -> Bool {
        investment.investmentAcronym.uppercased() != "CDB"
            || !Calendar.current.isDateInWeekend(date)
    }

    private func roundedToCents(_ amount: Decimal) -> Decimal {
        var amount = amount
        var roundedAmount = Decimal.zero
        NSDecimalRound(&roundedAmount, &amount, 2, .bankers)
        return roundedAmount
    }
    
    // MARK: - Bingo

    func toggleBingoChallenge(id: Int) {
        guard let index = bingoChallenges.firstIndex(where: { $0.id == id }) else {
            return
        }

        let wasCompleted = bingoChallenges[index].completed
        bingoChallenges[index].completed.toggle()

        if wasCompleted {
            if bingoChallenges[index].rewardGranted,
               let rewardValue = bingoChallenges[index].rewardValue,
               rewardValue > 0 {
                home.availableBalance -= rewardValue
                appendMovement(
                    description: "Desafio desfeito: \(bingoChallenges[index].task)",
                    operationType: .exit,
                    amount: rewardValue
                )
            }
            bingoChallenges[index].rewardGranted = false
        } else if !bingoChallenges[index].rewardGranted {
            bingoChallenges[index].rewardGranted = true

            if let rewardValue = bingoChallenges[index].rewardValue,
               rewardValue > 0 {
                home.availableBalance += rewardValue
                appendMovement(
                    description: "Desafio concluído: \(bingoChallenges[index].task)",
                    operationType: .entrance,
                    amount: rewardValue
                )
            }
        }

        home.completedChallenges = bingoChallenges.filter(\.completed).count
        persistState()
    }

    private func registerMovement(
        description: String,
        operationType: OperationType,
        amount: Decimal,
        relatedInvestmentID: UUID? = nil
    ) {
        guard amount > 0 else { return }

        appendMovement(
            description: description,
            operationType: operationType,
            amount: amount,
            relatedInvestmentID: relatedInvestmentID
        )
        persistState()
    }

    private func appendMovement(
        description: String,
        operationType: OperationType,
        amount: Decimal,
        relatedInvestmentID: UUID? = nil
    ) {
        let isEntrance = operationType == .entrance
        balanceMovements.insert(
            BalanceMovimentationModel(
                balanceIconName: isEntrance ? "entrance" : "exit",
                operationDescription: description,
                operationType: isEntrance ? "Crédito" : "Débito",
                operationAmount: amount,
                isEntrance: isEntrance,
                relatedInvestmentID: relatedInvestmentID
            ),
            at: 0
        )
    }

    private func persistState() {
        let state = PocketBankStorageState(
            home: home,
            missions: missions,
            rewards: rewards,
            bingoChallenges: bingoChallenges,
            movements: balanceMovements,
            investments: investments
        )

        do {
            try storage.save(state)
        } catch {
            NSLog("Falha ao salvar os dados locais: %@", String(describing: error))
        }
    }
}
