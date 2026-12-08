import SwiftUI

struct BingoView: View {

    let viewModel: HomeViewModel

    @State private var items: [BingoItem] = [

        BingoItem(
            id: 1,
            task: "Varrer a casa",
            reward: "R$ 2,00",
            rewardValue: 2,
            completed: false
        ),

        BingoItem(
            id: 2,
            task: "Arrumar a cama",
            reward: "R$ 3,00",
            rewardValue: 3,
            completed: false
        ),

        BingoItem(
            id: 3,
            task: "Guardar brinquedos",
            reward: "15 min de videogame",
            rewardValue: nil,
            completed: false
        ),

        BingoItem(
            id: 4,
            task: "Lavar a louça",
            reward: "R$ 5,00",
            rewardValue: 5,
            completed: false
        ),

        BingoItem(
            id: 5,
            task: "Ajudar na cozinha",
            reward: "Sorvete especial",
            rewardValue: nil,
            completed: false
        ),

        BingoItem(
            id: 6,
            task: "Regar as plantas",
            reward: "R$ 2,00",
            rewardValue: 2,
            completed: false
        ),

        BingoItem(
            id: 7,
            task: "Dar comida ao pet",
            reward: "Escolher o filme",
            rewardValue: nil,
            completed: false
        ),

        BingoItem(
            id: 8,
            task: "Organizar mochila",
            reward: "R$ 3,00",
            rewardValue: 3,
            completed: false
        ),

        BingoItem(
            id: 9,
            task: "Separar roupas",
            reward: "Passeio no parque",
            rewardValue: nil,
            completed: false
        )
    ]

    private let columns = [

        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    private var completedCount: Int {

        items.filter { $0.completed }.count
    }
    
    private func updateProgress() {

        viewModel.updateBingoProgress(
            completed: completedCount
        )
    }

    private var progress: Double {

        Double(completedCount) / Double(items.count)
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

                            ForEach(items.indices, id: \.self) { index in

                                BingoCard(
                                    item: items[index]
                                ) {

                                    withAnimation {
                                    
                                    let wasCompleted = items[index].completed

                                    items[index].completed.toggle()

                                    if !wasCompleted &&
                                        !items[index].rewardGranted {
                                        
                                        viewModel.completeBingoChallenge(
                                            rewardValue: items[index].rewardValue,
                                            description: items[index].task
                                        )
                                        
                                        items[index].rewardGranted = true}
                                        updateProgress()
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
