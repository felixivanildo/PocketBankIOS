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

    var savings: String? = nil
    var showIcon = true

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

            if let savings {

                Text("No cofrinho: \(savings)")
                    .font(.subheadline)
                    .foregroundStyle(Constants.Colors.textGreenTitle)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            .white,
            in: RoundedRectangle(cornerRadius: 22)
        )
    }
}

#Preview {

    VStack(spacing: 20) {

        BalanceCard(
            balance: "R$ 125,00",
            savings: "R$ 45,00"
        )

        BalanceCard(
            balance: "R$ 125,00",
            showIcon: false
        )
    }
    .padding()
    .background(Constants.Colors.backGroundGreen)
}
