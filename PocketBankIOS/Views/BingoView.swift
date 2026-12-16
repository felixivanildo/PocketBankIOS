import SwiftUI

struct BingoView: View {

    let viewModel: HomeViewModel

    private let columns = [

        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    private var completedCount: Int {

        viewModel.bingoChallenges.filter(\.completed).count
    }

    private var progress: Double {

        guard !viewModel.bingoChallenges.isEmpty else { return 0 }
        return Double(completedCount) / Double(viewModel.bingoChallenges.count)
    }

    var body: some View {

        ZStack(alignment: .top) {

            Constants.Colors.backGroundGreen
                .ignoresSafeArea()

            Constants.Colors.calmGreen
                .frame(height: 120)
                .ignoresSafeArea(edges: .top)

            ScrollView(showsIndicators: false) {

                VStack(spacing: 0) {

                    AppHeader(
                        title: "Bingo financeiro",
                        subtitle: "Pequenos desafios, grandes conquistas!"
                    )

                    VStack(
                        alignment: .leading,
                        spacing: 24
                    ) {

                        objectiveCard

                        Text("Sua cartela")
                            .font(
                                .system(
                                    size: 20,
                                    weight: .bold
                                )
                            )
                            .foregroundStyle(
                                Constants.Colors.textGreenDark
                            )

                        LazyVGrid(
                            columns: columns,
                            spacing: 12
                        ) {

                            ForEach(viewModel.bingoChallenges) { item in

                                BingoCard(
                                    item: item
                                ) {

                                    withAnimation {
                                        viewModel.toggleBingoChallenge(id: item.id)
                                    }
                                }
                            }
                        }

                        rewardCard
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, -16)
                    .padding(.bottom, 24)
                }
            }
        }
    }
}

private extension BingoView {

    var objectiveCard: some View {

        VStack(
            alignment: .leading,
            spacing: 12
        ) {

            Text("OBJETIVO FINAL")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(
                    Constants.Colors.textGreenTitle
                )

            Text("Complete os 9 desafios")
                .font(
                    .system(
                        size: 22,
                        weight: .bold
                    )
                )

            Text(
                "\(completedCount) de 9 concluídos"
            )
            .foregroundStyle(
                Constants.Colors.textGreenTitle
            )

            ProgressView(value: progress)
                .tint(
                    Constants.Colors.progress
                )
        }
        .padding(24)
        .background(.white)
        .clipShape(
            RoundedRectangle(cornerRadius: 28)
        )
    }

    var rewardCard: some View {

        HStack(spacing: 16) {

            RoundedRectangle(
                cornerRadius: 18
            )
            .fill(
                Constants.Colors.backGroundYellow
                    .opacity(0.45)
            )
            .frame(width: 64, height: 64)
            .overlay {

                Image(systemName: "star.fill")
                    .font(.title2)
                    .foregroundStyle(
                        Constants.Colors.backGroundYellowDark
                    )
            }

            VStack(
                alignment: .leading,
                spacing: 4
            ) {

                Text("Recompensa final")
                    .font(.title3.bold())

                Text("Noite de cinema em família")
                    .font(.headline)

                Text(
                    "Complete todos os desafios para desbloquear."
                )
                .font(.caption)
                .foregroundStyle(
                    Constants.Colors.textGreenTitle
                )
            }

            Spacer()
        }
        .padding(24)
        .background(
            Constants.Colors.backGroundYellowLight
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 28)
        )
    }
}

#Preview {

    BingoView(
        viewModel: HomeViewModel()
    )
}
