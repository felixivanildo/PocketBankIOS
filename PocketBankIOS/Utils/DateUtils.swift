//
//  DateUtils.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import Foundation

func formatOperationDate(_ dateString: String) -> String {
    let inputFormatter = DateFormatter()
    inputFormatter.dateFormat = "yyyy-MM-dd"
    inputFormatter.locale = Locale(identifier: "pt_BR")
    
    guard let date = inputFormatter.date(from: dateString) else {
        return dateString // Retorna a própria string caso o formato seja inválido
    }
    
    let calendar = Calendar.current
    
    if calendar.isDateInToday(date) {
        return "Hoje"
    } else if calendar.isDateInYesterday(date) {
        return "Ontem"
    } else {
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "dd MMM"
        outputFormatter.locale = Locale(identifier: "pt_BR")
        return outputFormatter.string(from: date).capitalized
    }
}


func formatToBrazilianDate(_ dateString: String) -> String {
    let inputFormatter = DateFormatter()
    inputFormatter.dateFormat = "yyyy-MM-dd"
    inputFormatter.locale = Locale(identifier: "pt_BR")
    
    guard let date = inputFormatter.date(from: dateString) else {
        return dateString // Retorna a própria string caso o formato seja inválido
    }
    
    let outputFormatter = DateFormatter()
    outputFormatter.dateFormat = "dd/MM/yyyy"
    outputFormatter.locale = Locale(identifier: "pt_BR")
    
    return outputFormatter.string(from: date)
}

var formattedMeetingDate: String {
    var selicRate: SelicRateModel? = nil

    guard let isoString = selicRate?.dataReuniaoCopom else { return "" }
    
    let isoFormatter = ISO8601DateFormatter()
    guard let date = isoFormatter.date(from: isoString) else { return isoString }
    
    let displayFormatter = DateFormatter()
    displayFormatter.locale = Locale(identifier: "pt_BR")
    displayFormatter.dateFormat = "dd/MM/yyyy"
    return displayFormatter.string(from: date)
}
