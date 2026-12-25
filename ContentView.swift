// xcode: set sdk=iOS

import SwiftUI
import Playgrounds

struct ContentView: View {
    let cartas = ["あ", "い", "う", "え", "お"]
    let leituras = ["A", "i", "u", "e", "o"]
    
    @State private var indiceAtual = 0
    @State private var mostrandoResposta = false
    @State private var arrasto = CGSize.zero
    @State private var aprendidos = 0
    @State private var revisando = 0
    
    var body: some View {
        
        
        TabView {
            ZStack {
                LinearGradient(colors: [.black, .red, .blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    Text("Hiraganas")
                        .font(.system(size: 50))
                    
                    
                    HStack(spacing: 12) {
                        Text(mostrandoResposta ? leituras[indiceAtual] : cartas[indiceAtual])
                            .font(.system(size: 200))
                            .padding(8)
                            .glassEffect(.clear)
                            .foregroundStyle(.gray)
                            .onTapGesture {
                                withAnimation {
                                    mostrandoResposta.toggle()
                                }
                            }
                            .offset(x: arrasto.width, y: arrasto.height * 0.9)
                            .rotationEffect(.degrees(Double(arrasto.width / 15)))
                            .gesture(
                                DragGesture()
                                    .onChanged { valor in
                                        arrasto = valor.translation
                                    }
                                    .onEnded { valor in
                                        if valor.translation.width > 100 {
                                            aprendidos += 1
                                            mostrandoResposta = false
                                            indiceAtual = (indiceAtual + 1) % cartas.count
                                        } else if valor.translation.width < -100 {
                                            revisando += 1
                                            mostrandoResposta = false
                                            indiceAtual = (indiceAtual + 1) % cartas.count
                                        }
                                        
                                        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                                            arrasto = .zero
                                        }
                                    }
                            )
                    }

                    }
                    
                }
                
            }
            
        }
        
    }


#Preview {
    ContentView()
}


