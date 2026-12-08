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

struct BalanceMovimentationModel {
    let balanceOperationId = UUID()
    var balanceIconName: String? = nil
    var operationDescription: String? = nil
    var operationType: String? = nil
    var operationWhen: String? = nil
    var operationAmount: Decimal
    var isEntrance: Bool = true
}


