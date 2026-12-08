//
//  CurrencyViewModel.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 07/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class CurrencyViewModel {

    private let service = CurrencyService()

    private(set) var currencies: [CurrencyModel] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    var selectedCurrency = "CAD"

    private let mainCodes = ["USD", "EUR", "GBP"]

    var mainCurrencies: [CurrencyModel] {
        mainCodes.compactMap { code in
            currencies.first { $0.quote == code }
        }
    }

    var otherCurrencies: [CurrencyModel] {
        currencies.filter {
            !mainCodes.contains($0.quote)
        }
        .sorted {
            $0.name.localizedCompare($1.name) == .orderedAscending
        }
    }

    var selectedCurrencyModel: CurrencyModel? {
        currencies.first {
            $0.quote == selectedCurrency
        }
    }

    func loadCurrencies() async {

        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let availableCodes = Set(Locale.commonISOCurrencyCodes)

            currencies = try await service.fetchRates()
                .filter {
                    $0.quote != "BRL" &&
                    availableCodes.contains($0.quote)
                }

            if !otherCurrencies.contains(where: {
                $0.quote == selectedCurrency
            }) {
                selectedCurrency = otherCurrencies.first?.quote ?? ""
            }

        } catch is CancellationError {
            return

        } catch {
            guard !Task.isCancelled else { return }

            errorMessage = Constants.Strings.conversaoErro
        }
    }

    func convert(
        balance: Decimal,
        currency: CurrencyModel
    ) -> String {

        let convertedValue = balance * currency.rate

        return convertedValue.formatted(
            .currency(code: currency.quote)
                .locale(Locale(identifier: "pt_BR"))
        )
    }
}
