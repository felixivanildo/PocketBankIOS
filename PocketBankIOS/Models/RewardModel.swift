//
//  RewardModel.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import Foundation

struct RewardModel: Identifiable {

    let id = UUID()
    let name: String
    let price: Decimal
    let icon: String

    var received = false
}
