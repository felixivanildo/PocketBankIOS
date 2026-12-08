//
//  CurrencyConversionCard.swift
//  PocketBankIOS
//
//  Created by Augusto, Eduardo Henrique Nicolete on 07/12/26.
//

import SwiftUI

struct CurrencyConversionCard: View {

    let balance: Decimal

    @State private var viewModel = CurrencyViewModel()
    
    @State private var showCurrencySheet = false

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text(Constants.Strings.conversaoSubTitulo)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(Constants.Colors.textGreenDark)

            if viewModel.isLoading {

                loadingView

            } else if let error = viewModel.errorMessage {

                errorView(error)

            } else {

                currenciesSection

                if !viewModel.otherCurrencies.isEmpty {
                    currencyPicker
                    convertedBalance
                }

                footer
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            .white,
            in: RoundedRectangle(cornerRadius: 18)
        )
        .task {
            await viewModel.loadCurrencies()
        }
        .sheet(isPresented: $showCurrencySheet) {

            CurrencySelectionSheet(
                currencies: viewModel.otherCurrencies,
                selectedCurrency: $viewModel.selectedCurrency
            )
        }
    }
}

private extension CurrencyConversionCard {

    var currenciesSection: some View {

        VStack(spacing: 14) {

            ForEach(viewModel.mainCurrencies) { currency in

                currencyRow(currency)

                Divider()
            }
        }
    }

    func currencyRow(
        _ currency: CurrencyModel
    ) -> some View {

        HStack(spacing: 12) {

            Text(currency.flag)
                .font(.system(size: 28))

            VStack(alignment: .leading, spacing: 4) {

                Text(currency.name)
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

            Text(
                viewModel.convert(
                    balance: balance,
                    currency: currency
                )
            )
            .font(.subheadline)
            .fontWeight(.bold)
            .foregroundStyle(Constants.Colors.calmGreen)
        }
    }
}

private extension CurrencyConversionCard {

    var currencyPicker: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(Constants.Strings.conversaoOutraMoeda)
                .font(.caption)
                .foregroundStyle(.secondary)

            Button {

                showCurrencySheet = true

            } label: {

                HStack(spacing: 12) {

                    if let currency = viewModel.selectedCurrencyModel {

                        Text(currency.flag)
                            .font(.system(size: 24))

                        Text(currency.name.capitalized)
                            .font(.subheadline)
                            .foregroundStyle(
                                Constants.Colors.textGreenDark
                            )

                    } else {

                        Text("Selecionar moeda")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(
                            Constants.Colors.calmGreen
                        )
                }
                .padding(12)
                .frame(maxWidth: .infinity)
                .background(
                    Constants.Colors.backGroundGreen,
                    in: RoundedRectangle(cornerRadius: 12)
                )
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
    }
}

private extension CurrencyConversionCard {

    @ViewBuilder
    var convertedBalance: some View {

        if let currency = viewModel.selectedCurrencyModel {

            VStack(alignment: .leading, spacing: 6) {

                Text(Constants.Strings.conversaoSaldo)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(
                    viewModel.convert(
                        balance: balance,
                        currency: currency
                    )
                )
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(Constants.Colors.calmGreen)
                .contentTransition(.numericText())

                Text("Cotação: \(currency.date)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(
                Constants.Colors.calmGreenLight,
                in: RoundedRectangle(cornerRadius: 14)
            )
            .animation(
                .easeInOut,
                value: viewModel.selectedCurrency
            )
        }
    }
}

private extension CurrencyConversionCard {

    var loadingView: some View {

        VStack(spacing: 12) {

            ProgressView()
                .tint(Constants.Colors.calmGreen)

            Text("Consultando cotações...")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
    }

    func errorView(_ message: String) -> some View {

        VStack(spacing: 12) {

            Image(systemName: "wifi.slash")
                .font(.title2)
                .foregroundStyle(Constants.Colors.danger)

            Text(message)
                .font(.caption)
                .multilineTextAlignment(.center)

            Button("Tentar novamente") {

                Task {
                    await viewModel.loadCurrencies()
                }
            }
            .tint(Constants.Colors.calmGreen)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }

    var footer: some View {

        HStack(spacing: 6) {

            Image(systemName: "info.circle")

            Text("Cotações de referência • Frankfurter")
        }
        .font(.caption2)
        .foregroundStyle(.secondary)
    }
}
