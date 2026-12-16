//
//  BingoItemModel.swift
//  PocketBankIOS
//
//  Created by Moraes, Thomas Pozzer on 07/12/26.
//

import Foundation

struct BingoItem: Identifiable, Codable {

    let id: Int

    let task: String

    let reward: String

    let rewardValue: Decimal?

    var completed: Bool

    var rewardGranted: Bool = false
}

