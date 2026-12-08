//
//  InvestimentosCard.swift
//  PocketBankIOS
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//

import SwiftUI

struct InvestimentosCard: View {
    let title = Constants.Strings.investimentosTitulo
    let subTitle = Constants.Strings.investimentosSubTitulo
    let subTitle2 = Constants.Strings.investimentosSubTitulo2

    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6)  {
                    
                    Text(title)
                        .font(.system(size: 14, weight: .bold))
                    
                    Text(subTitle)
                        .font(.system(size: 13, weight: .thin))
                        .contentTransition(.numericText())
                        .foregroundStyle(Constants.Colors.textGreenDark)
                    
                    Text(subTitle2)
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
    InvestimentosCard()
        .padding()
        .background(Constants.Colors.backGroundGreen)
}
