//
//  InvestmentTypeViewModel.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import Foundation

@Observable
final class InvestmentTypeViewModel {
    
    private(set) var model: [InvestmentTypeModel] = [
        InvestmentTypeModel(
            investmentName: "CDB",
            investimentDescription: "Certificado de Depósito Bancário com rentabilidade pós ou pré-fixada.",
            investmentAcronym: "CDB",
            investmentIncome: "",
            investmentTerm: "No dia Seguinte",
            investmentLiquidity: .daily,
            investmentRisk: ""
        ),
        InvestmentTypeModel(
            investmentName: "Tesouro Direto",
            investimentDescription: "Títulos públicos federais de baixo risco e liquidez diária.",
            investmentAcronym: "TD",
            investmentTerm: "No dia Seguinte",
            investmentLiquidity: .daily
        ),
        InvestmentTypeModel(
            investmentName: "LCI",
            investimentDescription: "Letras de Crédito Imobiliário ou do Agronegócio isentas de Imposto de Renda.",
            investmentAcronym: "LCI"
        ),
        InvestmentTypeModel(
            investmentName: "Fundos Imobiliários",
            investimentDescription: "Investimento em imóveis com distribuição mensal de dividendos.",
            investmentAcronym: "EFT"
        ),
        InvestmentTypeModel(
            investmentName: "LCA",
            investimentDescription: "Letras de Crédito Imobiliário ou do Agronegócio isentas de Imposto de Renda.",
            investmentAcronym: "LCA"
        )
    ]

}
