//
//  CurrencyService.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 07/12/26.
//

import Foundation

struct CurrencyService {

    func fetchRates() async throws -> [CurrencyModel] {

        let endpoint =
            "\(Constants.API.frankfurterBaseURL)/rates?base=BRL"

        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(
            [CurrencyModel].self,
            from: data
        )
    }
}
