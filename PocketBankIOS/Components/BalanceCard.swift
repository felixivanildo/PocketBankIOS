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
    
    var conversionBalance: Decimal? = nil

    @State
    private var isExpanded = false

    @State
    private var hasShownAnimal = false

    @State
    private var isCardBent = false

    var body: some View {

        ZStack(alignment: .topTrailing) {

            Image(systemName: "hare.fill")
                .font(.system(size: 48, weight: .medium))
                .foregroundStyle(Constants.Colors.backGroundYellowDark)
                .rotationEffect(.degrees(hasShownAnimal ? 0 : -18))
                .offset(x: -20, y: hasShownAnimal ? -26 : 12)
                .opacity(hasShownAnimal ? 1 : 0)
                .accessibilityHidden(true)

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

                conversionSection
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                .white,
                in: RoundedRectangle(cornerRadius: 22)
            )
            .rotation3DEffect(
                .degrees(isCardBent ? 3 : 0),
                axis: (x: 1, y: 0, z: 0),
                anchor: .top
            )
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.72).delay(0.15)) {
                hasShownAnimal = true
                isCardBent = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeInOut(duration: 0.35)) {
                    hasShownAnimal = false
                    isCardBent = false
                }
            }
        }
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
