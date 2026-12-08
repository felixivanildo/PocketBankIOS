//
//  CurrencySelectionSheet.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 07/12/26.
//

import SwiftUI

struct CurrencySelectionSheet: View {

    @Environment(\.dismiss) private var dismiss

    let currencies: [CurrencyModel]

    @Binding var selectedCurrency: String

    @State private var searchText = ""

    private var filteredCurrencies: [CurrencyModel] {

        guard !searchText.isEmpty else {
            return currencies
        }

        return currencies.filter {
            $0.name.localizedStandardContains(searchText) ||
            $0.quote.localizedStandardContains(searchText)
        }
    }

    var body: some View {

        NavigationStack {

            List {

                ForEach(filteredCurrencies) { currency in

                    Button {

                        selectedCurrency = currency.quote

                        dismiss()

                    } label: {

                        currencyRow(currency)
                    }
                    .buttonStyle(.plain)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Constants.Colors.backGroundGreen)
            .searchable(
                text: $searchText,
                placement: .navigationBarDrawer(
                    displayMode: .always
                ),
                prompt: "Buscar moeda"
            )
            .navigationTitle("Selecionar moeda")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {

                    Button {

                        dismiss()

                    } label: {

                        Image(systemName: "xmark")
                    }
                    .tint(Constants.Colors.calmGreen)
                    .accessibilityLabel("Fechar")
                }
            }
            .overlay {

                if filteredCurrencies.isEmpty {

                    ContentUnavailableView.search(
                        text: searchText
                    )
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private func currencyRow(
        _ currency: CurrencyModel
    ) -> some View {

        HStack(spacing: 14) {

            Text(currency.flag)
                .font(.system(size: 30))

            VStack(alignment: .leading, spacing: 4) {

                Text(currency.name.capitalized)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(
                        Constants.Colors.textGreenDark
                    )

                Text(currency.quote)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if selectedCurrency == currency.quote {

                Image(systemName: "checkmark.circle.fill")
                    .font(.title3)
                    .foregroundStyle(
                        Constants.Colors.calmGreen
                    )
            }
        }
        .padding(.vertical, 6)
        .contentShape(Rectangle())
    }
}
