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

    private(set) var home = HomeModel()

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

        home.availableBalance -= rewards[index].price

        rewards[index].received = true
    }
}
