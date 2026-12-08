//
//  InvestmentTypeModel.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import Foundation


struct InvestmentTypeModel: Identifiable {
    let investmentTypeId = UUID()
    var id: UUID { investmentTypeId } // Necessário para Identifiable (útil em ForEach e .sheet)
    
    var investmentName: String? = nil
    var investimentDescription: String? = nil
    var investmentAcronym: String? = nil
    var investmentIncome: String? = nil
    var investmentTerm: String? = nil
    var investmentLiquidity: InvestmentLiquidityRule = .unspecified
    var investmentRisk: String? = nil
 
    static let `default` = InvestmentTypeModel(
        investmentName: "",
        investimentDescription: "",
        investmentAcronym: ""
    )
}


