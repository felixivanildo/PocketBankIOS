//
//  BalanceConverter.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import Foundation

// MARK: - Formatação monetária

func currency(_ value: Decimal) -> String {

    value.formatted(
        .currency(code: "BRL")
        .locale(Locale(identifier: "pt_BR"))
    )
}
