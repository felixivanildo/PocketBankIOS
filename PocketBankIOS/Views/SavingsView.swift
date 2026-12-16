//
//  SavingView.swift
//  Untitled Project
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//


import SwiftUI

enum BottomSheetPage {
    case invests
    case details
    static let `default`: BottomSheetPage  = BottomSheetPage.invests
}

struct SavingsView: View {
    let homeViewModel: HomeViewModel
    let investmentModel: InvestmentTypeViewModel
    
    @State private var amount: Decimal = 0
    @State private var showInvestmentError = false
    @FocusState private var isInputFocused: Bool
    @State private var isSheetShown = false
    @State private var dollarAnimationTrigger = 0
    @State private var selectedSheet: BottomSheetPage = BottomSheetPage.default
    @State private var selectedInvestment: InvestmentTypeModel = .default
    @State private var cdiAnnualRate: Double?
    @State private var selicAnnualRate: Double?
    @State private var cdiRateError: String?
    @State private var selicRateError: String?
    @State private var isLoadingInvestmentRates = true

    @Binding var selectedTab: AppTab
    @Binding var selectedProfile: UserProfile
    
    var body: some View {
        ZStack(alignment: .top) {
            
            Constants.Colors.backGroundGreen
                .ignoresSafeArea()

            // Preenche o topo, incluindo a Dynamic Island
            Constants.Colors.calmGreen
                .frame(height: 120)
                .ignoresSafeArea(edges: .top)
            
            ScrollView(showsIndicators: false) {
                VStack (spacing: 0){
                
                AppHeader(
                    title: "Olá, \(selectedProfile.name)!",
                    subtitle: selectedProfile.subtitle,
                    icon: "sun.max.fill",
                    selectedProfile: $selectedProfile
                )
                
                VStack (spacing: 16){
                    
                 balanceCard
                 goalCardFunc(){
                     selectedTab = .bingo
                 }
                    
                investimentosCardFunc {
                    isSheetShown = !isSheetShown
                }
                    
                 balanceMovment
                   
                }.padding(.horizontal, 20)
                    .padding(.top, -16)
                    .padding(.bottom, 24)
                
              }
            }
                
        }.sheet(
            isPresented: $isSheetShown,
            onDismiss: { dollarAnimationTrigger += 1 }
        ) {
            
            if(selectedSheet == BottomSheetPage.invests){
                ScrollView{
                    investmentsSheet
                }
            } else {
                ScrollView{
                    investmentDetailsSheet
                }
            }
        }
        .task {
            homeViewModel.refreshMaturedInvestments()
            await refreshInvestmentsAtNextDay()
        }
        .task {
            await loadInvestmentRates()
        }

    }
    
    

private var balanceCard: some View {
        BalanceCard(
            title: selectedProfile == .child
                ? "SALDO DISPONÍVEL"
                : "SALDO DISPONÍVEL DO LUCAS",
            balance: homeViewModel.currency(
                homeViewModel.home.availableBalance
            ),
            investedAmount: homeViewModel.currency(
                homeViewModel.totalInvestedAmount
            ),
            conversionBalance: homeViewModel.home.availableBalance
        )
    }
    
    
private func goalCardFunc(
        onTap: @escaping () -> Void
    ) -> some View {

    Button(action: onTap) {
        goalCard
    }
    .buttonStyle(.plain)
}


private var goalCard: some View {
    VStack(alignment: .leading, spacing: 12){
        GoalCard(
            goalName: homeViewModel.home.savingsGoalName,
            balance: homeViewModel.currency(
                homeViewModel.home.savingsBalance
            ),
            savings: homeViewModel.currency(
                homeViewModel.home.savingsBalance
            ),
            moneyGoal: homeViewModel.currency(
                homeViewModel.home.savingsGoalAmount
            ),
            progress: homeViewModel.home.savingsProgress
        )
    }
}

private func investimentosCardFunc(
        onTap: @escaping () -> Void
    ) -> some View {
        Button(action: onTap){
            investimentosCard
        }
        .buttonStyle(.plain)
}
    
    private func loadInvestInfo(_ invest: InvestmentTypeModel) {
        selectedInvestment = invest
        selectedSheet = BottomSheetPage.details
    }
    

private var investimentosCard: some View {
        VStack(alignment: .leading, spacing: 12){
            Text("Area de Investimentos")
                .font(.system(size: 20, weight: .bold))
                .frame(alignment: .leading)
            DisclosureGroup("Taxas diárias"){
                SelicCardView()
                CdiCardView()
            }.tint(Constants.Colors.calmGreen)
                .padding(14)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .font(.system(size: 13, weight: .bold))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Constants.Colors.strokeGreen, lineWidth: 1)
                }

            DisclosureGroup("Disponível") {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Total aplicado registrado")
                        .font(.system(size: 14, weight: .semibold))

                    Text(homeViewModel.currency(
                        homeViewModel.totalInvestedAmount
                    ))
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(Constants.Colors.calmGreen)

                    WhiteFintechChartView(
                        title: "Previsão de rendimento",
                        dataByPeriod: investmentChartDataByPeriod,
                        showsVariation: false
                    )

                    Text("Registros antigos usam CDI/Selic atuais quando disponíveis. A projeção supõe reinvestimento; o resgate real continua no dia seguinte.")
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)

                    if let cdiRateError {
                        Text(cdiRateError)
                            .font(.system(size: 11))
                            .foregroundStyle(.red)
                    }
                    if let selicRateError {
                        Text(selicRateError)
                            .font(.system(size: 11))
                            .foregroundStyle(.red)
                    }
                }
                .padding(.top, 12)
            }
            .tint(Constants.Colors.calmGreen)
            .padding(14)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .font(.system(size: 13, weight: .bold))
            .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(Constants.Colors.strokeGreen, lineWidth: 1)
            }

            InvestimentosCard(animationTrigger: $dollarAnimationTrigger) {
                isSheetShown = !isSheetShown

            }
        }
    }

    private var investmentChartDataByPeriod: [ChartPeriod: [ChartDataPoint]] {
        let calendar = Calendar.current
        let now = Date()
        let earningsByDay = homeViewModel.projectedInvestmentEarningsByDay(
            through: 365,
            asOf: now,
            fallbackDailyRates: currentDailyReturnRates
        )
        var dataByPeriod: [ChartPeriod: [ChartDataPoint]] = [:]

        for period in ChartPeriod.allCases {
            let dayCount: Int
            switch period {
            case .oneDay: dayCount = 1
            case .fiveDays: dayCount = 5
            case .oneMonth: dayCount = 30
            case .sixMonths: dayCount = 180
            case .oneYear: dayCount = 365
            }

            dataByPeriod[period] = (0...dayCount).compactMap { offset in
                guard let date = calendar.date(
                    byAdding: .day,
                    value: offset,
                    to: now
                ) else {
                    return nil
                }
                let earnings = earningsByDay[offset] ?? .zero
                return ChartDataPoint(
                    date: date,
                    value: NSDecimalNumber(decimal: earnings).doubleValue
                )
            }
        }
        return dataByPeriod
    }

    private func dailyReturnRate(
        for investment: InvestmentTypeModel
    ) -> Decimal? {
        let acronym = (investment.investmentAcronym ?? "").uppercased()
        return currentDailyReturnRates[acronym]
    }

    private var currentDailyReturnRates: [String: Decimal] {
        var rates: [String: Decimal] = [:]
        if let cdiAnnualRate {
            rates["CDB"] = dailyRate(
                annualRate: cdiAnnualRate,
                annualBasis: 252
            )
        }
        if let selicAnnualRate {
            rates["TD"] = dailyRate(
                annualRate: selicAnnualRate,
                annualBasis: 365
            )
        }
        return rates
    }

    private func dailyRate(
        annualRate: Double,
        annualBasis: Double
    ) -> Decimal {
        let rate = (pow(1 + annualRate / 100, 1 / annualBasis) - 1) * 100
        return Decimal(rate)
    }

    private func requiresMarketRate(
        for investment: InvestmentTypeModel
    ) -> Bool {
        ["CDB", "TD"].contains(
            (investment.investmentAcronym ?? "").uppercased()
        )
    }

    private var investmentButtonTitle: String {
        if isLoadingInvestmentRates && requiresMarketRate(for: selectedInvestment) {
            return "Atualizando taxas..."
        }
        guard amount > 0 else { return "Investir" }
        return "Investir \(homeViewModel.currency(amount))"
    }

    private func loadInvestmentRates() async {
        defer { isLoadingInvestmentRates = false }

        do {
            let rate = try await CdiService().fetchLatestCdi()
            cdiAnnualRate = rate.numericValue
            cdiRateError = nil
        } catch {
            cdiRateError = "CDI indisponível: \(error.localizedDescription)"
        }

        do {
            let rate = try await SelicService().fetchLatestSelic()
            selicAnnualRate = rate.metaSelic
            selicRateError = nil
        } catch {
            selicRateError = "Selic indisponível: \(error.localizedDescription)"
        }
    }

    private func refreshInvestmentsAtNextDay() async {
        while !Task.isCancelled {
            let calendar = Calendar.current
            let startOfToday = calendar.startOfDay(for: .now)
            guard let nextDay = calendar.date(
                byAdding: .day,
                value: 1,
                to: startOfToday
            ) else {
                return
            }

            let delay = max(nextDay.timeIntervalSinceNow, 1)
            do {
                try await Task.sleep(
                    nanoseconds: UInt64(delay * 1_000_000_000)
                )
            } catch {
                return
            }
            homeViewModel.refreshMaturedInvestments()
        }
    }
    
private var balanceMovment: some View {
    ScrollView{
        LazyVStack(alignment: .leading){
            Text("Extrato Recente")
                .font(.system(size: 20, weight: .semibold))

            if homeViewModel.balanceMovements.isEmpty {
                Text("Nenhuma movimentação registrada")
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                    .padding(.vertical, 12)
            } else {
                ForEach(homeViewModel.balanceMovements, id: \.balanceOperationId) { item in
                    BalanceMoviment(
                        balanceIconName: OperationType(from: item.balanceIconName ?? "")?.rawValue ?? OperationType.questionMark.rawValue,
                        operationDescription: item.operationDescription,
                        operationTipe: item.operationType,
                        operationWhen: formatOperationDate(item.operationWhen),
                        operationAmount: currency(item.operationAmount)
                    )
                }
            }
        }
    }
}
    
private var investmentDetailsSheet: some View {
    VStack{
        VStack(alignment: .leading, spacing: 20) {
                    // Cabeçalho: Título, Subtítulo e Botão Fechar (X)
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Conheça o \(selectedInvestment.investmentAcronym ?? "Investimento")")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundStyle(.primary)

                            Text("Um jeito de aprender sobre renda fixa")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Button {
                            isSheetShown = false
                            selectedSheet = BottomSheetPage.default
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(.secondary)
                                .frame(width: 32, height: 32)
                                .contentShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.top, 8)

                    // Seção "Como funciona?" com Badge da Sigla (CDB)
                    HStack(alignment: .top, spacing: 14) {
                        Text(selectedInvestment.investmentAcronym ?? "")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(Constants.Colors.calmGreen)
                            .frame(width: 48, height: 48)
                            .background(
                                Constants.Colors.balanceMovimentationGreen,
                                in: RoundedRectangle(cornerRadius: 14)
                            )

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Como funciona?")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundStyle(.primary)

                            Text(selectedInvestment.investimentDescription ?? "É como emprestar ao banco e receber juros pelo tempo combinado.")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }

                    dynamicRateCard
                    // Blocos de Informação
                    VStack(alignment: .leading, spacing: 16) {
                        InfoSection(
                            title: "Rendimento",
                            description: "Pode variar conforme as condições."
                        )

                        InfoSection(
                            title: "Prazo",
                            description: "Definido na simulação escolhida."
                        )

                        InfoSection(
                            title: "Liquidez",
                            description: selectedInvestment.investmentLiquidity.title
                        )

                        InfoSection(
                            title: "Riscos",
                            description: "Não existe investimento sem risco."
                        )
                    }

                    Spacer(minLength: 8)

                    // --- NOVO: Componente Simples de Valor para Investir ---
                       VStack(alignment: .leading, spacing: 10) {
                           Text("Simular valor")
                               .font(.system(size: 14, weight: .bold))
                               .foregroundStyle(.primary)

                           HStack(spacing: 8) {
                               HStack(spacing: 4) {
                                   Text("R$")
                                       .font(.system(size: 16, weight: .bold))
                                       .foregroundStyle(Constants.Colors.calmGreen)

                                   TextField("0,00", value: $amount, format: .number.precision(.fractionLength(2)))
                                       .font(.system(size: 18, weight: .bold))
                                       .keyboardType(.decimalPad)
                                       .focused($isInputFocused)
                                       .environment(\.locale, Locale(identifier: "pt_BR"))
                               }
                               .padding(.horizontal, 12)
                               .frame(height: 44)
                               .background(Constants.Colors.inputGrey)
                               .clipShape(RoundedRectangle(cornerRadius: 12))
                               .overlay {
                                   RoundedRectangle(cornerRadius: 12)
                                       .strokeBorder(Constants.Colors.strokeGreen, lineWidth: 1)
                               }

                               // Atalhos rápidos compactos
                               ForEach([Decimal(5), Decimal(10), Decimal(20)], id: \.self) { quickValue in
                                   Button {
                                       amount += quickValue
                                   } label: {
                                       Text("+\(NSDecimalNumber(decimal: quickValue).intValue)")
                                           .font(.system(size: 13, weight: .bold))
                                           .foregroundStyle(Constants.Colors.calmGreen)
                                           .frame(width: 44, height: 44)
                                           .background(
                                               Constants.Colors.balanceMovimentationGreen,
                                               in: RoundedRectangle(cornerRadius: 12)
                                           )
                                   }
                                   .buttonStyle(.plain)
                               }
                           }
                       }

                       Spacer(minLength: 4)

                       // Banner Educativo
                       Text("EXEMPLO EDUCATIVO • SEM DINHEIRO REAL")
                           .font(.system(size: 11, weight: .bold))
                           .frame(maxWidth: .infinity)
                           .padding(.vertical, 10)
                           .background(Constants.Colors.atentionYellowLight)

                       // Botão Principal (adapta o texto se houver valor digitado)
                       Button {
                           isInputFocused = false
                           guard homeViewModel.invest(
                               amount: amount,
                               in: selectedInvestment,
                               dailyReturnRatePercent: dailyReturnRate(
                                   for: selectedInvestment
                               )
                           ) else {
                               showInvestmentError = true
                               return
                           }
                           amount = 0
                           isSheetShown = false
                           selectedSheet = BottomSheetPage.default
                       } label: {
                           Text(investmentButtonTitle)
                               .font(.system(size: 16, weight: .bold))
                               .foregroundStyle(.black.opacity(0.85))
                               .frame(maxWidth: .infinity)
                               .frame(height: 50)
                               .background(
                                Constants.Colors.calmGreenLight,
                                   in: RoundedRectangle(cornerRadius: 14)
                               )
                       }
                       .buttonStyle(.plain)
                       .disabled(
                           amount <= 0 ||
                               (isLoadingInvestmentRates &&
                                requiresMarketRate(for: selectedInvestment))
                       )
                    Button {
                        isSheetShown = false
                        selectedSheet = BottomSheetPage.default
                    } label: {
                        Text("Sair")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(.black.opacity(0.85))
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                Constants.Colors.atentionYellow,
                                in: RoundedRectangle(cornerRadius: 14)
                            )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 12)
                // Configurações nativas do Bottom Sheet (alça superior e altura)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(28)
                .alert("Não foi possível investir", isPresented: $showInvestmentError) {
                    Button("OK", role: .cancel) {}
                } message: {
                    Text("Informe um valor positivo que não ultrapasse o saldo disponível.")
                }
    }
}
    

    
// Subcomponente para evitar repetição dos blocos de texto
private struct InfoSection: View {
    let title: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.primary)

            Text(description)
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(.secondary)
        }
    }
}
    
private var investmentsSheet: some View {
    VStack(alignment: .leading, spacing: 20) {
        // Cabeçalho
        VStack(alignment: .leading, spacing: 6) {
            Text("Onde Guardar?")
                .font(.headline)
            
            Text("Escolha uma opção para conhecer.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        
        // Card de Opção (LIC, LCA, CDB)
        ForEach(investmentModel.model, id: \.investmentTypeId){ item in
            Button {loadInvestInfo(item)}
            label: {
                HStack(spacing: 12) {
                    Text(item.investmentAcronym ??  "")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(Constants.Colors.calmGreen)
                        .frame(width: 46, height: 46)
                        .background(
                            Constants.Colors.balanceMovimentationGreen,
                            in: RoundedRectangle(cornerRadius: 14)
                        )
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.investmentName ?? "")
                            .font(.system(size: 17, weight: .bold))
                        
                        Text(item.investimentDescription ?? "")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.secondary)
                            .foregroundStyle(Constants.Colors.textGreenTitle)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "info")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(Constants.Colors.calmGreen)
                        .frame(width: 29, height: 29)
                        .background(
                            Constants.Colors.balanceMovimentationGreen,
                            in: Circle()
                        )
                }
                .padding(12)
                .frame(maxWidth: .infinity, maxHeight: 88, alignment: .leading)
                .overlay{
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Constants.Colors.strokeGreen, lineWidth:  Constants.Layout.cardDefaultStrokeThickness
                        )
                }
            }.buttonStyle(.plain)

        
        }
         
        
        Text("Toque no i para entender prazo, riscos e liquidez.")
            .font(.system(size: 12, weight: .light))
            .foregroundStyle(Constants.Colors.textGreenTitle)

        
        // Botão Inferior
        Button("Voltar ao cofrinho") {
            isSheetShown = false
            selectedSheet = BottomSheetPage.default
        }
        .font(.system(size: 15, weight: .semibold))
        .frame(maxWidth: .infinity)
        .padding()
        .background(Constants.Colors.sheetButtonGreen, in: RoundedRectangle(cornerRadius: 14))
        .foregroundStyle(Constants.Colors.calmGreen)
    }
    .presentationDetents([.large])
    .presentationDragIndicator(.visible)
    .padding(.horizontal, 20)
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    .padding(.top, 28)
    .padding(.bottom, 16)
}
    
@ViewBuilder
private var dynamicRateCard: some View {
    switch (selectedInvestment.investmentAcronym ?? "").uppercased() {
    case "CDB":
        CdiCardView() // Card que chama a API do CDI
    case "TD":
        SelicCardView() // Card que chama a API da Meta Selic
        
    default:
        EmptyView()
    }
}

    

}



#Preview {
    NavigationStack {
        SavingsView(
            homeViewModel: HomeViewModel(),
            investmentModel: InvestmentTypeViewModel(),
            selectedTab: .constant(.savings),
            selectedProfile: .constant(.child)
        )
    }}
