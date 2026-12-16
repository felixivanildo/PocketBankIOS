//
//  RewardModel.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import Foundation

struct RewardModel: Identifiable, Codable {

    let id: UUID
    let name: String
    let price: Decimal
    let icon: String

    var received = false

    init(
        id: UUID = UUID(),
        name: String,
        price: Decimal,
        icon: String,
        received: Bool = false
    ) {
        self.id = id
        self.name = name
        self.price = price
        self.icon = icon
        self.received = received
    }
}
