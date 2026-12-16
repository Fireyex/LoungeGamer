//
//  ContentView.swift
//  LoungeGamer
//
//  Created by Alumno on 23/09/26.
//

import SwiftUI

struct ContentView: View {
    @State private var navigationPath = [AppRoute]()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack {
                Color(hex: "DDC1FF")
                    .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    VStack(spacing: 12) {
                        Text("ARCADE LOUNGE")
                            .font(AppTypography.title)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                        
                        Text("Reserva salas con PCs gama alta y consolas para tu grupo de amigos")
                            .font(AppTypography.title2)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black.opacity(0.7))
                            .padding(.horizontal, 24)
                    }
                    
                    Spacer()
                    
                    Image("Loungeicon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height: 300)
                    
                    Spacer()
                    
                    Button(action: {
                        navigationPath.append(.salas)
                    }) {
                        VStack(spacing: 4) {
                            Text("Vamos")
                                .font(AppTypography.title2)
                                .bold()
                                .foregroundColor(.black)
                            
                            Rectangle()
                                .fill(Color.black)
                                .frame(height: 3)
                        }
                        .fixedSize()
                    }
                    .padding(.bottom, 30)
                }
            }
            // MAPEO GLOBAL DE RUTAS A SUS VISTAS
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .inicio:
                    ContentView()
                case .salas:
                    PantallaSalasView(navigationPath: $navigationPath)
                case .catalogo:
                    PantallaCatalogoView()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
