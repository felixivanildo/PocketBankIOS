//
//  BalanceMoviment.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import SwiftUI

struct BalanceMoviment: View {
    
    var balanceIconName: String? = nil
    var operationDescription: String? = nil
    var operationTipe: String? = nil
    var operationWhen: String? = nil
    var isEntrance: Bool = true
    
    var body: some View {
        HStack{
            VStack{
                Image(systemName: balanceIconName ?? "")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(Constants.Colors.calmGreen)
                    .frame(width: 46, height: 46)
                    .background(
                        Constants.Colors.balanceMovimentationGreen,
                        in: RoundedRectangle(cornerRadius: 14)
                    )
            }
            
            VStack (alignment: .leading, spacing: 8){
                Text(operationDescription ?? "")
                    .font(.system(size: 14, weight: .bold))
                           
                Text("\(operationWhen ?? "") • \(operationTipe ?? "")")
                    .font(.system(size: 12, weight: .thin))
            }
            
           Spacer() 
                       
           if isEntrance {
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
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                .white,
                in: RoundedRectangle(cornerRadius: 22)
                )
    }
}

#Preview {
    BalanceMoviment(
        balanceIconName: "arrow.up.right",
        operationDescription: "Investimento em LCI",
        operationTipe: "saida de conta",
        operationWhen: "Hoje"
    )
}
