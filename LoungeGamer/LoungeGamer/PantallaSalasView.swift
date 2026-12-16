//
//  PantallaSalasView.swift
//  LoungeGamer
//
//  Created by Alumno on 23/09/26.
//

import SwiftUI

struct PantallaSalasView: View {
    @Binding var navigationPath: [AppRoute]
    var body: some View {
        ZStack {
            Color(hex: "121212")
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    
                    // --- TÍTULO PRINCIPAL ---
                    Text("Salas Disponibles")
                        .font(AppTypography.headline)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.horizontal)
                        .padding(.top, 10)
                    
                    // --- SECCIÓN 1: ZONAS PLAYSTATION ---
                    VStack(alignment: .leading, spacing: 14) {
                        // Título de la sección
                        HStack {
                            Text("Zonas PlayStation")
                                .font(AppTypography.title2)
                                .foregroundColor(.white)
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .bold()
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                TarjetaSalaView(
                                    titulo: "Sala Pro PS5\nHasta 4 Amigos",
                                    precio: "S/18 hr",
                                    etiqueta: "4K OLED",
                                    colorFondo: Color(hex: "D4C5F9") // Lila
                                )
                                
                                TarjetaSalaView(
                                    titulo: "Zona PS5 + VR2\nIndividual/Dúo",
                                    precio: "S/15 hr",
                                    etiqueta: "Visor VR",
                                    colorFondo: Color(hex: "FF9F76") // Coral
                                )
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // --- SECCIÓN 2: ZONAS PC GAMING ---
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Text("Zonas PC High-End")
                                .font(AppTypography.title2)
                                .foregroundColor(.white)
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .bold()
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal)
                        
                        // Scroll Horizontal de Tarjetas
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                TarjetaSalaView(
                                    titulo: "Arena Squad PC\n5 Equipos",
                                    precio: "S/25 hr",
                                    etiqueta: "240Hz",
                                    colorFondo: Color(hex: "FAF089") // Amarillo
                                )
                                
                                TarjetaSalaView(
                                    titulo: "Booth Streaming\nPC Dual Setup",
                                    precio: "S/20 hr",
                                    etiqueta: "Aislado",
                                    colorFondo: Color(hex: "D4C5F9") // Lila
                                )
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    Button(action: {
                        navigationPath.append(.catalogo)
                    }) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Explorar Catálogo")
                                    .font(AppTypography.title2)
                                    .bold()
                                    .foregroundColor(.black)
                                Text("Consulta los juegos")
                                    .font(AppTypography.body)
                                    .foregroundColor(.black.opacity(0.8))
                            }
                            Spacer()
                            Image(systemName: "arrow.right.circle.fill")
                                .font(.title)
                                .foregroundColor(.black)
                        }
                        .padding(20)
                        .background(Color(hex: "FAF089"))
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct TarjetaSalaView: View {
    let titulo: String
    let precio: String
    let etiqueta: String
    let colorFondo: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Título de la sala
            Text(titulo)
                .font(AppTypography.title2)
                .bold()
                .foregroundColor(.black)
                .lineLimit(2)
            
            Spacer()
            
            // Precio destacado
            Text(precio)
                .font(AppTypography.body)
                .bold()
                .foregroundColor(.black)
            
            // Etiqueta inferior
            Text(etiqueta)
                .font(.caption)
                .bold()
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Color.black.opacity(0.15))
                .foregroundColor(.black)
        }
        .padding(18)
        .frame(width: 250, height: 180)
        .background(colorFondo)
        .cornerRadius(16)
    }
}

#Preview {
    NavigationStack {
        PantallaSalasView(navigationPath: .constant([]))
    }
}
