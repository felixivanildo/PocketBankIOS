//
//  CdiModel.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 08/12/26.
//

import Foundation

struct BacenRateModel: Codable, Identifiable {
    var id: String { data }
    
    let data: String
    let valor: String

    var numericValue: Double {
        Double(valor.replacingOccurrences(of: ",", with: ".")) ?? 0.0
    }
}
