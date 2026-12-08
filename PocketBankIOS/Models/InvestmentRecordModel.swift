import Foundation

enum InvestmentLiquidityRule: Codable, Equatable {
    case daily
    case atMaturity
    case afterBusinessDays(Int)
    case afterCalendarDays(Int)
    case unspecified

    var title: String {
        switch self {
        case .daily:
            return "Liquidez diária"
        case .atMaturity:
            return "Resgate no vencimento"
        case .afterBusinessDays(let days):
            return "Resgate após \(days) dias úteis"
        case .afterCalendarDays(let days):
            return "Resgate após \(days) dias corridos"
        case .unspecified:
            return "Prazo de resgate não informado"
        }
    }
}

struct InvestmentRecordModel: Identifiable, Codable {
    let id: UUID
    let investmentName: String
    let investmentAcronym: String
    let investedAmount: Decimal
    let investedAt: Date
    let liquidityRule: InvestmentLiquidityRule

    init(
        id: UUID = UUID(),
        investmentName: String,
        investmentAcronym: String,
        investedAmount: Decimal,
        investedAt: Date = .now,
        liquidityRule: InvestmentLiquidityRule
    ) {
        self.id = id
        self.investmentName = investmentName
        self.investmentAcronym = investmentAcronym
        self.investedAmount = investedAmount
        self.investedAt = investedAt
        self.liquidityRule = liquidityRule
    }
}
