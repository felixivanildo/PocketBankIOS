//
//  BalanceMovimentationViewModel.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import Foundation

@Observable
final class BalanceMovimentationViewModel {
    private(set) var model: [BalanceMovimentationModel] = [
        BalanceMovimentationModel(
            balanceIconName: "entrance",
            operationDescription: "Transferência Pix recebida",
            operationType: "entrance",
            operationWhen: Date(),
            operationAmount: 1250.00,
            isEntrance: true
        ),
        BalanceMovimentationModel(
            balanceIconName: "investment",
            operationDescription: "Investimento em LCI",
            operationType: "investment",
            operationWhen: makeDate("2026-10-02"),
            operationAmount: 500.00,
            isEntrance: false
        ),
        BalanceMovimentationModel(
            balanceIconName: "exit",
            operationDescription: "Pagamento Supermercado",
            operationType: "exit",
            operationWhen: makeDate("2026-11-02"),
            operationAmount: 342.90,
            isEntrance: false
        ),
        BalanceMovimentationModel(
            balanceIconName: "entrance",
            operationDescription: "Salário Mensal",
            operationType: "entrance",
            operationWhen: makeDate("2026-12-03"),
            operationAmount: 4800.00,
            isEntrance: true
        ),
        BalanceMovimentationModel(
            balanceIconName: "investment",
            operationDescription: "Aplicação Tesouro Selic",
            operationType: "investment",
            operationWhen: makeDate("2026-12-02"),
            operationAmount: 1000.00,
            isEntrance: false
        ),
        BalanceMovimentationModel(
            balanceIconName: "exit",
            operationDescription: "Conta de Energia",
            operationType: "exit",
            operationWhen: makeDate("2026-12-02"),
            operationAmount: 189.45,
            isEntrance: false
        )
    ]
    
    func extractIconRawValue(_ type: String?) -> OperationType {
        return OperationType(from: type ?? "") ?? OperationType.questionMark
    }
}

private func makeDate(_ dateString: String) -> Date {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd"
    return formatter.date(from: dateString) ?? Date()
}
