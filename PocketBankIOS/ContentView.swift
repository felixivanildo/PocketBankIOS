import SwiftUI


struct ContentView: View {
    
    //Fazendo testes de implementacao aqui por enquanto.
    //Organizando o que pode ser constante
    //Tomei a liberdade de fazer um conversor de hexadecimal para cor do string para facilitar o acompanhamento do figma
    var body: some View {
        VStack{
            HStack(spacing: 0){
                VStack{
                    Text("TOTAL GUARDADO")
                        .font(.custom("Inter-Font", size: 11.28))
                    
                    
                }
                .padding(Constants.Layout.cardDefaultPadding)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                
                VStack {
                    Text("something")
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(Constants.Colors.calmGreen))
            
            }.frame(
                minWidth: Constants.Layout.cardMinWidth,
                maxWidth: Constants.Layout.cardMaxWidth,
                maxHeight: Constants.Layout.cardMaxHeight
               )
            .background(Color(Constants.Colors.cardWhite))
            .cornerRadius(Constants.Layout.cardCornerRadius)

            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(Constants.Colors.backGroundGreen))
        
        

    }
}

#Preview {
    ContentView()
}
  


