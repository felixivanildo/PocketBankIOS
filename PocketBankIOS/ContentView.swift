import SwiftUI


struct ContentView: View {
    
    //Fazendo testes de implementacao aqui por enquanto.
    //Organizando o que pode ser constante
    //Tomei a liberdade de fazer um conversor de hexadecimal para cor do string para facilitar o acompanhamento do figma
    var body: some View {
        VStack{
            HStack(spacing: 0){
                VStack(alignment: .leading){
                    Text("TOTAL GUARDADO")
                        .font(.custom("Inter-Font", size: 11.28))
                        .fontWeight(.bold)
                    
                    Text("RS 45,00")
                        .padding(.top, 4.46)
                        .font(.custom("Inter-Font", size: 33))
                        .fontWeight(.bold)


                    Text("Dinheiro Virtual - simulacao")
                        .padding(.top, 2)
                        .font(.custom("Inter-Font", size: 13.54))
                }
                .padding(Constants.Layout.cardDefaultPadding)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                
                
                VStack {
                    Image("Fun Dollar Sign")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 42, maxHeight: 42)
                        .padding(.bottom, 24)
                        .padding(.trailing, 30)
                }
                .frame(maxWidth: 100, maxHeight: .infinity)
            
            }.frame(
                minWidth: Constants.Layout.cardMinWidth,
                maxWidth: Constants.Layout.cardMaxWidth,
                maxHeight: Constants.Layout.cardMaxHeight
               )
            .background(Color(Constants.Colors.cardWhite))
            .cornerRadius(Constants.Layout.cardCornerRadius)
            .overlay(RoundedRectangle(cornerRadius: Constants.Layout.cardCornerRadius).stroke(Color(Constants.Colors.strokeGreen), lineWidth: Constants.Layout.cardDefaultStrokeThickness))

            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(Constants.Colors.backGroundGreen))
        
        

        AppTabBar()
    }
}

#Preview {
    ContentView()
}
  


