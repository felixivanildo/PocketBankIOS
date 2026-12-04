//
//  SavingViewModel.swift
//  Untitled Project
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//


import Foundation
import Combine

@Observable
class SavingsViewModel {
    
    private(set) var model: SavingsCardModel
    
    init(model: SavingsCardModel = SavingsCardModel(
        title: "TOTAL GUARDADO",
        savedAmount: 45.00,
        goalName: "Bicicleta",
        balance: 125.00,
        savings: 45.00,
        moneyGoal: 200.00,
        progress: 0
    )) {
        self.model = model
    }
    
    // Propriedades computadas prontas para a View
    var titleText: String {
        model.title
    }
    
    func formattedAmount(_ value: Decimal) -> String {
        
        value.formatted(
            .currency(code: "BRL")
            .locale(Locale(identifier: "pt_BR")))
    }
    
    
   
    func calculateProgress(_ goal: Decimal, _ balance: Decimal) -> Double {
        //previne divisao por 0
        guard goal > 0 else { return 0.0 }
        
        let result = balance / goal
        let doubleValue = NSDecimalNumber(decimal: result).doubleValue
        
        return min(max(doubleValue, 0.0), 1.0)
    }


   
}


