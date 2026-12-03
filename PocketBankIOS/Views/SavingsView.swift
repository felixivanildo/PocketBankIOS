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
            VStack(spacing: 16) {
                Text("Detalhes da Operação")
                    .font(.headline)
                    .padding(.top, 24)

                Text("Transferência Pix recebida • R$ 1.250,00")
                    .foregroundStyle(.secondary)

                Spacer()

                Button("Fechar") {
                    isSheetShown = false
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.green, in: RoundedRectangle(cornerRadius: 14))
                .foregroundStyle(.white)
            }
            .padding(20)
            // Controla as alturas possíveis do Bottom Sheet
            .presentationDetents([.medium, .large])
            // Mostra a barrinha cinza de arrastar no topo
            .presentationDragIndicator(.visible)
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
            selectedTab: .constant(.savings),
            selectedProfile: .constant(.child)
        )
    }}
