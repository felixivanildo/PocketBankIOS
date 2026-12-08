//
//  CdiViewModel.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 08/12/26.
//

import Foundation
import SwiftUI

@Observable
final class CdiViewModel {
    
    // MARK: - Properties
    
    private let service: CdiServiceProtocol
    
    var cdiRate: BacenRateModel? = nil
    var isLoading: Bool = false
    var errorMessage: String? = nil

    // MARK: - Init
    
    init(service: CdiServiceProtocol = CdiService()) {
        self.service = service
    }

    // MARK: - Computed Properties
    
    var formattedCdiRate: String {
        guard let rate = cdiRate?.numericValue else { return "--" }
        return String(format: "%.2f%% a.a.", rate).replacingOccurrences(of: ".", with: ",")
    }

    var formattedMonthlyEstimate: String {
        guard let annualRate = cdiRate?.numericValue, annualRate > 0 else { return "--" }
        // Conversão aproximada de taxa anual (252 dias úteis) para mensal (21 dias úteis)
        let monthly = (pow(1 + (annualRate / 100), 1.0 / 12.0) - 1) * 100
        return String(format: "~%.2f%% a.m.", monthly).replacingOccurrences(of: ".", with: ",")
    }

    var referenceDate: String {
        cdiRate?.data ?? ""
    }

    // MARK: - Actions
    
    @MainActor
    func loadCdiRate() async {
        isLoading = true
        errorMessage = nil
        
        do {
            cdiRate = try await service.fetchLatestCdi()
        } catch {
            errorMessage = "Não foi possível carregar o CDI."
        }
        
        isLoading = false
    }
}
