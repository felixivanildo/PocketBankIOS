//
//  SelicResponse.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 08/12/26.
//

import Foundation

// Resposta raiz da API do BCB
struct SelicResponse: Codable {
    let conteudo: [SelicRateModel]
}

// Item dentro do array "conteudo"
struct SelicRateModel: Codable, Identifiable {
    var id: String { dataReuniaoCopom }
    
    let dataReuniaoCopom: String
    let vies: String
    let metaSelic: Double

    enum CodingKeys: String, CodingKey {
        case dataReuniaoCopom = "DataReuniaoCopom"
        case vies = "Vies"
        case metaSelic = "MetaSelic"
    }
}
