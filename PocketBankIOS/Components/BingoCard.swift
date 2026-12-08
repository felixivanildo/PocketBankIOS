import SwiftUI

struct BingoCard: View {

    let item: BingoItem

    let onTap: () -> Void

    var body: some View {

        Button {

            onTap()

        } label: {

            VStack(spacing: 14) {

                Circle()
                    .fill(
                        item.completed
                        ? Constants.Colors.progress
                        : Constants.Colors.calmGreenLight
                    )
                    .frame(width: 40, height: 40)
                    .overlay {

                        if item.completed {

                            Image(systemName: "gift.fill")
                                .foregroundStyle(.white)

                        } else {

                            Image(systemName: "checklist")
                                .foregroundStyle(
                                    Constants.Colors.calmGreen
                                )
                        }
                    }

                if item.completed {

                    VStack(spacing: 6) {

                        Text("Recompensa")
                            .font(.caption)

                        Text(item.reward)
                            .font(.headline)
                            .multilineTextAlignment(.center)
                    }

                } else {

                    Text(item.task)
                        .font(.headline)
                        .multilineTextAlignment(.center)
                }
            }
            .foregroundStyle(
                Constants.Colors.textGreenDark
            )
            .frame(maxWidth: .infinity)
            .frame(height: 150)
            .padding(12)
            .background(
                item.completed
                ? Constants.Colors.calmGreenLight
                : .white
            )
            .overlay {

                RoundedRectangle(cornerRadius: 24)
                    .stroke(
                        Color.gray.opacity(0.10),
                        lineWidth: 1
                    )
            }
            .clipShape(
                RoundedRectangle(cornerRadius: 24)
            )
        }
        .buttonStyle(.plain)
        .animation(
            .spring(
                response: 0.35,
                dampingFraction: 0.7
            ),
            value: item.completed
        )
    }
}
