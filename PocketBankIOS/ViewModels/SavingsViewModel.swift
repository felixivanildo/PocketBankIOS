//
//  SavingViewModel.swift
//  Untitled Project
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//


import Foundation
import Combine

class ContentViewModel: ObservableObject {
    @Published private var model: SavingsCardModel
    
    init(model: SavingsCardModel = SavingsCardModel(
        title: "TOTAL GUARDADO",
        savedAmount: 45.00,
        subtitle: "Dinheiro Virtual - simulacao",
        iconName: "Fun Dollar Sign"
    )) {
        self.model = model
    }
    
    // Propriedades computadas prontas para a View
    var titleText: String {
        model.title
    }
    
    var formattedAmount: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "pt_BR")
        // Retorna algo como "R$ 45,00" (ou "RS 45,00" se preferir manter literal)
        return formatter.string(from: NSNumber(value: model.savedAmount)) ?? "R$ 0,00"
    }
    
    var subtitleText: String {
        model.subtitle
    }
    
    var iconName: String {
        model.iconName
    }
    
    // Exemplo de ação futura que a View pode chamar
    func addSavings(amount: Double) {
        model = SavingsCardModel(
            title: model.title,
            savedAmount: model.savedAmount + amount,
            subtitle: model.subtitle,
            iconName: model.iconName
        )
    }
}