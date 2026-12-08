//
//  SelicViewModel.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 08/12/26.
//

import Foundation
import SwiftUI

@Observable
final class SelicViewModel {
    
    // MARK: - Properties
    
    private let service: SelicServiceProtocol
    
    var selicRate: SelicRateModel? = nil
    var isLoading: Bool = false
    var errorMessage: String? = nil

    // MARK: - Init
    
    init(service: SelicServiceProtocol = SelicService()) {
        self.service = service
    }

    // MARK: - Computed Properties
    
    var formattedMetaSelic: String {
        guard let rate = selicRate?.metaSelic else { return "--" }
        return String(format: "%.2f%% a.a.", rate).replacingOccurrences(of: ".", with: ",")
    }

    var formattedMeetingDate: String {
        guard let isoString = selicRate?.dataReuniaoCopom else { return "" }
        
        let isoFormatter = ISO8601DateFormatter()
        guard let date = isoFormatter.date(from: isoString) else { return isoString }
        
        let displayFormatter = DateFormatter()
        displayFormatter.locale = Locale(identifier: "pt_BR")
        displayFormatter.dateFormat = "dd/MM/yyyy"
        return displayFormatter.string(from: date)
    }

    // MARK: - Actions
    
    @MainActor
    func loadSelicRate() async {
        isLoading = true
        errorMessage = nil
        
        do {
            selicRate = try await service.fetchLatestSelic()
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
