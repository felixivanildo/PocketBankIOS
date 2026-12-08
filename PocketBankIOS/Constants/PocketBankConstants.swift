//
//  PocketBankConstants.swift
//  Untitled Project
//
//  Created by Filho, Ivanildo Felix da Silva on 01/12/26.
//

import SwiftUI

enum Constants {

    enum Colors {
        static let calmGreen = Color("078F98")
        static let calmGreenLight = Color("E0F5F0")
        static let cardWhite = Color("E0EEEA")
        static let backGroundGreen = Color("F2FAF8")
        static let backGroundYellow = Color("FFD85C")
        static let backGroundYellowLight = Color("FFF4CD")
        static let backGroundYellowDark = Color("A57600")
        static let textGreenTitle = Color("637D7E")
        static let textGreenDark = Color("103B40")
        static let progress = Color("39A875")
        static let danger = Color("D65C5C")
        static let dangerLight = Color("FBE7E5")
        static let strokeGreen = Color("E0EEEA")
        static let balanceMovimentationGreen = Color("DBF5EC")
        static let sheetButtonGreen = Color("E5F5F0")
        static let inputGrey = Color("F3F8F6")
        static let atentionYellowLight = Color("FFF4D1")
        static let atentionYellow = Color("FFD85C")
    

    }
    
    enum Layout {
           static let cardMinWidth: CGFloat = 300
           static let cardMaxWidth: CGFloat = 394.87
           static let cardMaxHeight: CGFloat = 141.03
           static let cardCornerRadius: CGFloat = 22
           static let cardDefaultPadding: CGFloat = 20
           static let cardDefaultStrokeThickness: CGFloat = 1
       }
    
    enum Strings {
        static let meuCofrinhoTitulo: String = "Meu Cofrinho"
        static let meuCofrinhoSubTitulo: String = "Guarde hoje para realizar amanha"
        static let premiosTitulo: String = "Pêmios"
        static let premiosSubTitulo: String = "Suas conquistas viram momentos especiais!"
        static let homeFilhoSubTitulo: String = "Vamos fazer seu dinheiro crescer?"
        static let homePaisSubTitulo: String = "Acompanhe a evolução financeira do Lucas."
        static let missoesTitulo: String =  "Missões"
        static let missoesPaiSubtitulo: String = "Gerencie as missões do Lucas"
        static let novaMissaoTitulo: String =  "Nova Missão"
        static let novaMissaoSubtitulo: String = "Crie um desafio para seu filho"
        static let conversaoTitulo = "Meu dinheiro pelo mundo"
        static let conversaoSubTitulo = "Seu saldo em outras moedas"
        static let conversaoOutraMoeda = "Consultar outra moeda"
        static let conversaoSaldo = "Saldo convertido"
        static let conversaoErro = "Não foi possível consultar as cotações."
        static let investimentosTitulo: String = "Aprenda como o dinheiro cresce"
        static let investimentosSubTitulo: String = "Conheça LCI, CDB e ETF."
        static let investimentosSubTitulo2: String = "Ver opções e informações"
        static let goalCardTitulo: String = "Minha meta:"
    }
    
    enum API {
        static let frankfurterBaseURL = "https://api.frankfurter.dev/v2"
        static let bacenSelicURL = "https://bcb.gov.br/api/servico/sitebcb/taxaselic/ultima?withCredentialss=false"
        static let bacenCdiBaseURL = "https://api.bcb.gov.br/dados/serie"
        static let bacenCdiSeriesCode = "bcdata.sgs.12"
        static let bacenIpcaSeriesCode = "bcdata.sgs.443"
        static let bacenSelicSeriesCode = "bcdata.sgs.11"
        static let bacenCdiLatestDataPath = "dados/ultimos/1?formato=json"
    }
    
}
