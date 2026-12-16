//
//  BalanceMovimentationModel.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import Foundation

enum OperationType: String {
    case entrance = "arrow.up"
    case exit = "arrow.down"
    case investiment = "arrow.up.right"
    case questionMark = "questionMark"
    
    init?(from string: String) {
            switch string.lowercased() {
            case "entrance":
                self = .entrance
            case "exit":
                self = .exit
            case "investiment", "investment":
                self = .investiment
            default:
                return nil
            }
        }

}

struct BalanceMovimentationModel: Codable {
    let balanceOperationId: UUID
    var balanceIconName: String? = nil
    var operationDescription: String? = nil
    var operationType: String? = nil
    var operationWhen: Date
    var operationAmount: Decimal
    var isEntrance: Bool = true
    var relatedInvestmentID: UUID? = nil

    init(
        balanceOperationId: UUID = UUID(),
        balanceIconName: String? = nil,
        operationDescription: String? = nil,
        operationType: String? = nil,
        operationWhen: Date = .now,
        operationAmount: Decimal,
        isEntrance: Bool = true,
        relatedInvestmentID: UUID? = nil
    ) {
        self.balanceOperationId = balanceOperationId
        self.balanceIconName = balanceIconName
        self.operationDescription = operationDescription
        self.operationType = operationType
        self.operationWhen = operationWhen
        self.operationAmount = operationAmount
        self.isEntrance = isEntrance
        self.relatedInvestmentID = relatedInvestmentID
    }
}


