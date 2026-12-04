    //
    //  SavingView.swift
    //  Untitled Project
    //
    //  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
    //


    import SwiftUI

    struct SavingsView: View {
        // Instancia o ViewModel e observa suas alterações
        let viewModel: SavingsViewModel
        let balanceModel: BalanceMovimentationViewModel
        let investmentModel: InvestmentTypeViewModel
        
        @State private var isSheetShown = false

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
                    
            }.sheet(isPresented: $isSheetShown) {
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

                    
                    }
                     
                    
                    Text("Toque no i para entender prazo, riscos e liquidez.")
                        .font(.system(size: 12, weight: .light))
                        .foregroundStyle(Constants.Colors.textGreenTitle)

                    
                    // Botão Inferior
                    Button("Voltar ao cofrinho") {
                        isSheetShown = false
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

        }
        
        

    private var balanceCard: some View {
            BalanceCard(
                title: selectedProfile == .child
                    ? "SALDO DISPONÍVEL"
                    : "SALDO DISPONÍVEL DO LUCAS",
                balance:
                    viewModel.formattedAmount(viewModel.model.balance)
                ,
                savings: viewModel.formattedAmount(viewModel.model.savedAmount)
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
                goalName: viewModel.model.goalName,
                balance: viewModel.formattedAmount(viewModel.model.savedAmount),
                savings:  viewModel.formattedAmount(viewModel.model.savings),
                moneyGoal:  viewModel.formattedAmount(viewModel.model.moneyGoal),
                progress: viewModel.calculateProgress(viewModel.model.moneyGoal, viewModel.model.balance)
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
        

    private var investimentosCard: some View {
            VStack(alignment: .leading, spacing: 12){
                Text("Area de Investimentos")
                    .font(.system(size: 20, weight: .bold))
                    .frame(alignment: .leading)
                
                InvestimentosCard()
            }
        }
        
    private var balanceMovment: some View {
        ScrollView{
            LazyVStack(alignment: .leading){
                Text("Extrato Recente")
                    .font(.system(size: 20, weight: .semibold))
                ForEach(balanceModel.model, id: \.balanceOperationId){
                    item in
                    BalanceMoviment(
                        balanceIconName: balanceModel.extractIconRawValue(item.balanceIconName).rawValue,
                        operationDescription: item.operationDescription,
                        operationTipe: item.operationType,
                        operationWhen: formatOperationDate(item.operationWhen ?? ""),
                        operationAmount: currency(item.operationAmount)
                    )
                }
            }
        }
    }

    }



    #Preview {
        NavigationStack {
            SavingsView(
                viewModel: SavingsViewModel(),
                balanceModel: BalanceMovimentationViewModel(),
                investmentModel: InvestmentTypeViewModel(),
                selectedTab: .constant(.savings),
                selectedProfile: .constant(.child)
            )
        }}
