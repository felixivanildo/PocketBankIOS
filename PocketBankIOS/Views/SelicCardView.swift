//
//  SelicView.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 08/12/26.
//

import SwiftUI

struct SelicCardView: View {
    @State private var viewModel = SelicViewModel()

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text("TAXA SELIC ATUAL")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundStyle(.secondary)

                if viewModel.isLoading {
                    ProgressView()
                        .tint(Constants.Colors.calmGreen)
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .font(.system(size: 12))
                        .foregroundStyle(.red)
                } else {
                    Text(viewModel.formattedMetaSelic)
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundStyle(Constants.Colors.calmGreen)

                    if !viewModel.formattedMeetingDate.isEmpty {
                        Text("Reunião Copom: \(viewModel.formattedMeetingDate)")
                            .font(.system(size: 12))
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Spacer()

            Button {
                Task {
                    await viewModel.loadSelicRate()
                }
            } label: {
                Image(systemName: "arrow.clockwise")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(Constants.Colors.calmGreen)
                    .frame(width: 34, height: 34)
                    .background(Constants.Colors.balanceMovimentationGreen, in: Circle())
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(Constants.Colors.strokeGreen, lineWidth: Constants.Layout.cardDefaultStrokeThickness)
        }
        .task {
            await viewModel.loadSelicRate()
        }
    }
}

#Preview {
    SelicCardView()
}
