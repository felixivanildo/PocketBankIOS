import SwiftUI


struct ContentView: View {
    
    //Fazendo testes de implementacao aqui por enquanto.
    //Organizando o que pode ser constante
    //Tomei a liberdade de fazer um conversor de hexadecimal para cor do string para facilitar o acompanhamento do figma
    var body: some View {
        VStack{
            Text("something")
        }
        .frame(minWidth: Constants.Layout.cardMinWidth,
               maxWidth: Constants.Layout.cardMaxWidth,
               maxHeight: Constants.Layout.cardMaxHeight
        )
        .background(Color(Constants.Colors.calmGreen))
        .cornerRadius(Constants.Layout.cardCornerRadius)
        

    }
}

#Preview {
    ContentView()
}
  


