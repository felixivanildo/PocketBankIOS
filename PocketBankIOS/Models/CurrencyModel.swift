//
//  CurrencyModel.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 07/12/26.
//

import Foundation

struct CurrencyModel: Codable, Identifiable {

    let date: String
    let base: String
    let quote: String
    let rate: Decimal

    var id: String {
        quote
    }

    var name: String {
        Locale(identifier: "pt_BR")
            .localizedString(forCurrencyCode: quote) ?? quote
    }

    var flag: String {
        switch quote {
        case "USD": return "🇺🇸"
        case "EUR": return "🇪🇺"
        case "GBP": return "🇬🇧"
        case "JPY": return "🇯🇵"
        case "CAD": return "🇨🇦"
        case "AUD": return "🇦🇺"
        case "CHF": return "🇨🇭"
        case "CNY": return "🇨🇳"
        case "ARS": return "🇦🇷"
        case "MXN": return "🇲🇽"
        case "CLP": return "🇨🇱"
        case "UYU": return "🇺🇾"
        case "KRW": return "🇰🇷"
        case "INR": return "🇮🇳"
        default: return "🌐"
        }
    }
}
