//
//  CdiCardView.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 08/12/26.
//

import SwiftUI

struct CdiCardView: View {
    @State private var viewModel = CdiViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Cabeçalho do Card
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Taxa CDI Hoje")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)

                    Text("Referência de renda fixa (Bacen)")
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    Task {
                        await viewModel.loadCdiRate()
                    }
                } label: {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(Constants.Colors.calmGreen)
                        .frame(width: 32, height: 32)
                        .background(Constants.Colors.balanceMovimentationGreen, in: Circle())
                }
                .buttonStyle(.plain)
                .disabled(viewModel.isLoading)
            }

            Divider()

            // Corpo de Valores
            if viewModel.isLoading {
                HStack {
                    Spacer()
                    ProgressView()
                        .tint(Constants.Colors.calmGreen)
                    Spacer()
                }
                .padding(.vertical, 8)
            } else if let error = viewModel.errorMessage {
                Text(error)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.red)
            } else {
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("RENDIMENTO ANUAL")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(.secondary)

                        Text(viewModel.formattedCdiRate)
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundStyle(Constants.Colors.calmGreen)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 2) {
                        Text("EQUIVALENTE MENSAL")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(.secondary)

                        Text(viewModel.formattedMonthlyEstimate)
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundStyle(.primary)
                    }
                }

                if !viewModel.referenceDate.isEmpty {
                    Text("Atualizado em \(viewModel.referenceDate) • Fonte: Banco Central")
                        .font(.system(size: 11, weight: .regular))
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(Constants.Colors.strokeGreen, lineWidth: Constants.Layout.cardDefaultStrokeThickness)
        }
        .task {
            await viewModel.loadCdiRate()
        }
    }
}
