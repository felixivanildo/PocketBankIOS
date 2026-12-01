//
//  HomeViewModel.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import Foundation
import Observation

@Observable
final class HomeViewModel {

    var home = HomeModel()

    func currency(_ value: Double) -> String {
        value.formatted(
            .currency(code: "BRL")
            .locale(Locale(identifier: "pt_BR"))
        )
    }
}
