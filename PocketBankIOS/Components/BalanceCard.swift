//
//  BalanceCard.swift
//  Untitled Project
//
//  Created by Augusto, Eduardo Henrique Nicolete on 01/12/26.
//

import SwiftUI

struct BalanceCard: View {

    var title = "SALDO DISPONÍVEL"

    let balance: String

    var investedAmount: String? = nil
    var showIcon = true
    
    var conversionBalance: Decimal? = nil

    @State
    private var isExpanded = false

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            HStack(alignment: .top) {

                VStack(alignment: .leading, spacing: 6) {

                    Text(title)
                        .font(.caption)
                        .foregroundStyle(Constants.Colors.textGreenTitle)

                    Text(balance)
                        .font(.system(size: 34, weight: .bold))
                        .contentTransition(.numericText())
                        .foregroundStyle(Constants.Colors.textGreenDark)
                }

                Spacer()

                if showIcon {

                    Image(systemName: "dollarsign")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(Constants.Colors.backGroundYellowDark)
                        .frame(width: 46, height: 46)
                        .background(
                            Constants.Colors.backGroundYellowLight,
                            in: RoundedRectangle(cornerRadius: 14)
                        )
                }
            }

            if let investedAmount {

                Text("Total investido: \(investedAmount)")
                    .font(.subheadline)
                    .foregroundStyle(Constants.Colors.textGreenTitle)
            }
            
            conversionSection
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            .white,
            in: RoundedRectangle(cornerRadius: 22)
        )
    }
    
    @ViewBuilder
    private var conversionSection: some View {

        if let conversionBalance {

            Divider()
                .overlay(.white.opacity(0.3))

            Button {

                withAnimation(.easeInOut(duration: 0.3)) {
                    isExpanded.toggle()
                }

            } label: {

                HStack(spacing: 10) {

                    Image(systemName: "globe")
                        .foregroundStyle(
                            Constants.Colors.backGroundYellow
                        )

                    Text(Constants.Strings.conversaoTitulo)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(Constants.Colors.textGreenTitle)

                    Spacer()

                    Image(
                        systemName: isExpanded
                            ? "chevron.up"
                            : "chevron.down"
                    )
                    .foregroundStyle(Constants.Colors.textGreenTitle)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if isExpanded {

                CurrencyConversionCard(
                    balance: conversionBalance
                )
                .transition(
                    .opacity.combined(with: .move(edge: .top))
                )
            }
        }
    }
}
