//
//  GoalCard.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import SwiftUI

struct GoalCard: View {
    
    let title = Constants.Strings.goalCardTitulo
    
    var goalName: String? = nil

    let balance: String

    var savings: String? = nil
    
    var moneyGoal: String? = nil
    
    var progress: Double? = nil
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 16) {
            
            
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6)  {
                    
                    Text("\(title) \(goalName ?? "")")
                        .font(.caption)
                        .fontWeight(.bold)
                    
                    Text("\(savings ?? "") de \(moneyGoal ?? "")")
                        .font(.system(size: 13, weight: .thin))
                        .contentTransition(.numericText())
                        .foregroundStyle(Constants.Colors.textGreenDark)
                    
                    
                    ProgressView(value: progress ?? 0)
                        .scaleEffect(x: 1, y: 2, anchor: .center)
                        .tint(Constants.Colors.progress)
                        .padding(.top, 15)
                    
                    Text("\(Int((progress ?? 0) * 100))% concluído")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(Constants.Colors.calmGreen)
                        .padding(.top, 13)

                }
                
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
    GoalCard(goalName: "Cicleta", balance: "R$ 45", savings: "R$ 40", moneyGoal: "R$  50", progress: 45/50 )
        .padding()
        .background(Constants.Colors.backGroundGreen)
}
