//
//  SavingView.swift
//  Untitled Project
//
//  Created by Filho, Ivanildo Felix da Silva on 03/12/26.
//


import SwiftUI

struct ContentView: View {
    // Instancia o ViewModel e observa suas alterações
    @StateObject private var viewModel = ContentViewModel()
    
    var body: some View {
        VStack {
            HStack(spacing: 0) {
                VStack(alignment: .leading) {
                    Text(viewModel.titleText)
                        .font(.custom("Inter-Font", size: 11.28))
                        .fontWeight(.bold)
                    
                    Text(viewModel.formattedAmount)
                        .padding(.top, 4.46)
                        .font(.custom("Inter-Font", size: 33))
                        .fontWeight(.bold)
                    
                    Text(viewModel.subtitleText)
                        .padding(.top, 2)
                        .font(.custom("Inter-Font", size: 13.54))
                }
                .padding(Constants.Layout.cardDefaultPadding)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                VStack {
                    Image(viewModel.iconName)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 42, maxHeight: 42)
                        .padding(.bottom, 24)
                        .padding(.trailing, 30)
                }
                .frame(maxWidth: 100, maxHeight: .infinity)
                
            }
            .frame(
                minWidth: Constants.Layout.cardMinWidth,
                maxWidth: Constants.Layout.cardMaxWidth,
                maxHeight: Constants.Layout.cardMaxHeight
            )
            .background(Color(Constants.Colors.cardWhite))
            .cornerRadius(Constants.Layout.cardCornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: Constants.Layout.cardCornerRadius)
                    .stroke(Color(Constants.Colors.strokeGreen), lineWidth: Constants.Layout.cardDefaultStrokeThickness)
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(Constants.Colors.backGroundGreen))
        
        AppTabBar()
    }
}

#Preview {
    ContentView()
}
