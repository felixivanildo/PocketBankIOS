import SwiftUI
import Charts

// MARK: - Models

struct ChartDataPoint: Identifiable {
    let id = UUID()
    let date: Date
    let value: Double
}

enum ChartPeriod: String, CaseIterable {
    case oneDay = "1D"
    case fiveDays = "5D"
    case oneMonth = "1M"
    case sixMonths = "6M"
    case oneYear = "1A"
}

// MARK: - View

struct WhiteFintechChartView: View {
    
    // MARK: - Properties
    
    let title: String
    let dataByPeriod: [ChartPeriod: [ChartDataPoint]]
    let showsVariation: Bool
    
    @State private var selectedPeriod: ChartPeriod = .oneMonth
    @State private var rawSelectedDate: Date? = nil

    init(
        title: String,
        dataByPeriod: [ChartPeriod: [ChartDataPoint]],
        showsVariation: Bool = true
    ) {
        self.title = title
        self.dataByPeriod = dataByPeriod
        self.showsVariation = showsVariation
    }
    
    // Paleta de Cores (Fundo Branco)
    private let cardBackground = Color.white
    private let elevatedSurface = Color(.systemGray6)
    private let accentGreen = Constants.Colors.calmGreen
    private let negativeCoral = Color(red: 0.90, green: 0.25, blue: 0.25)
    
    // MARK: - Computed Properties
    
    private var currentData: [ChartDataPoint] {
        dataByPeriod[selectedPeriod] ?? []
    }
    
    private var selectedPoint: ChartDataPoint? {
        guard let rawSelectedDate else { return nil }
        return currentData.min(by: {
            abs($0.date.timeIntervalSince(rawSelectedDate)) < abs($1.date.timeIntervalSince(rawSelectedDate))
        })
    }
    
    private var displayedValue: Double {
        selectedPoint?.value ?? currentData.last?.value ?? 0.0
    }
    
    private var variation: (diff: Double, percent: Double, isPositive: Bool) {
        guard let first = currentData.first?.value, first > 0 else {
            return (0, 0, true)
        }
        let diff = displayedValue - first
        let percent = (diff / first) * 100
        return (diff, percent, diff >= 0)
    }
    
    private var activeColor: Color {
        variation.isPositive ? accentGreen : negativeCoral
    }
    
    // MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            headerSection
            chartCanvas
            periodSegmentedControl
        }
        .padding(18)
        .background(cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(Constants.Colors.strokeGreen, lineWidth: Constants.Layout.cardDefaultStrokeThickness)
        }
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 4)
    }
}

// MARK: - Subviews

private extension WhiteFintechChartView {
    
    var headerSection: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                Text(title.uppercased())
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .tracking(0.8)
                    .foregroundStyle(.secondary)

                Text(formatCurrency(displayedValue))
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
                    .contentTransition(.numericText())

                Text(selectedPoint != nil ? formatDate(selectedPoint!.date) : selectedPeriod.rawValue)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if showsVariation {
                HStack(spacing: 4) {
                    Image(systemName: variation.isPositive ? "arrow.up.right" : "arrow.down.right")
                        .font(.system(size: 11, weight: .bold))

                    Text(String(format: "%+.2f%%", variation.percent))
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                }
                .foregroundStyle(activeColor)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(activeColor.opacity(0.14), in: Capsule())
            }
        }
    }

    var chartCanvas: some View {
        Chart(currentData) { point in
            AreaMark(
                x: .value("Data", point.date),
                y: .value("Valor", point.value)
            )
            .interpolationMethod(.monotone)
            .foregroundStyle(
                LinearGradient(
                    colors: [
                        activeColor.opacity(0.24),
                        activeColor.opacity(0.04),
                        .clear
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )

            LineMark(
                x: .value("Data", point.date),
                y: .value("Valor", point.value)
            )
            .interpolationMethod(.monotone)
            .lineStyle(StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
            .foregroundStyle(activeColor)

            if let selectedPoint, selectedPoint.id == point.id {
                RuleMark(x: .value("Selecionado", point.date))
                    .lineStyle(StrokeStyle(lineWidth: 1.5))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.clear, activeColor.opacity(0.7), .clear],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )

                PointMark(
                    x: .value("Data", point.date),
                    y: .value("Valor", point.value)
                )
                .symbolSize(110)
                .foregroundStyle(activeColor.opacity(0.25))

                PointMark(
                    x: .value("Data", point.date),
                    y: .value("Valor", point.value)
                )
                .symbolSize(45)
                .foregroundStyle(activeColor)
            }
        }
        .chartXAxis(.hidden)
        .chartYAxis(.hidden)
        .chartYScale(domain: .automatic(includesZero: false))
        .chartXSelection(value: $rawSelectedDate)
        .frame(height: 140)
    }

    var periodSegmentedControl: some View {
        HStack(spacing: 4) {
            ForEach(ChartPeriod.allCases, id: \.self) { period in
                let isSelected = selectedPeriod == period

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                        selectedPeriod = period
                        rawSelectedDate = nil
                    }
                } label: {
                    Text(period.rawValue)
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(isSelected ? .white : .secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(
                            isSelected ? activeColor : Color.clear,
                            in: RoundedRectangle(cornerRadius: 10)
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(4)
        .background(elevatedSurface, in: RoundedRectangle(cornerRadius: 14))
    }
}

// MARK: - Helpers & Mock Data

extension WhiteFintechChartView {
    
    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: NSNumber(value: value)) ?? "R$ 0,00"
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.dateFormat = "dd MMM, HH:mm"
        return formatter.string(from: date)
    }
    
    static func mockData() -> [ChartPeriod: [ChartDataPoint]] {
        let now = Date()
        let calendar = Calendar.current
        
        func buildSeries(days: Int, startValue: Double, growth: Double) -> [ChartDataPoint] {
            (0..<days).map { index in
                let date = calendar.date(byAdding: .day, value: -(days - index), to: now) ?? now
                let wave = sin(Double(index) * 0.5) * 1.5
                let value = startValue + (Double(index) * growth) + wave
                return ChartDataPoint(date: date, value: max(value, 1))
            }
        }
        
        return [
            .oneDay: buildSeries(days: 12, startValue: 100.0, growth: 0.15),
            .fiveDays: buildSeries(days: 15, startValue: 100.0, growth: 0.4),
            .oneMonth: buildSeries(days: 30, startValue: 100.0, growth: 0.6),
            .sixMonths: buildSeries(days: 24, startValue: 100.0, growth: 1.8),
            .oneYear: buildSeries(days: 36, startValue: 100.0, growth: 2.5)
        ]
    }
}

// MARK: - Preview

#Preview {
    WhiteFintechChartView(
        title: "Simulação de rendimento (CDB)",
        dataByPeriod: WhiteFintechChartView.mockData()
    )
    .padding()
}
