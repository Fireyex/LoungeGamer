import SwiftUI
import Combine

struct PantallaCatalogoView: View {
    @StateObject var viewModel = CatalogoViewModel()
    @State private var filtroPlataforma: String = "Todos"
    
    let plataformasDisponibles = ["Todos", "PC", "PS5", "Switch", "Android / iOS"]
    
    var juegosFiltrados: [Juego] {
        if filtroPlataforma == "Todos" {
            return viewModel.juegos
        } else {
            return viewModel.juegos.filter { $0.plataforma.contains(filtroPlataforma) }
        }
    }

    var body: some View {
        ZStack {
            // Fondo Negro Plano de la referencia
            Color(hex: "121212")
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {
                
                // --- TÍTULO PRINCIPAL ---
                Text("Filtro de Catálogo")
                    .font(AppTypography.title)
                    .bold()
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    .padding(.top, 10)
                
                // --- SECCIÓN DE CATEGORÍAS (PILLS / CÁPSULAS) ---
                VStack(alignment: .leading, spacing: 12) {
                    Text("Dispositivos")
                        .font(AppTypography.title2)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.horizontal)
                    
                    // Chips con Scroll Horizontal
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(plataformasDisponibles, id: \.self) { plataforma in
                                Button(action: {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        filtroPlataforma = plataforma
                                    }
                                }) {
                                    Text(plataforma)
                                        .font(AppTypography.thin)
                                        .bold()
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(
                                            filtroPlataforma == plataforma ?
                                            Color(hex: "FAF089") : Color.clear
                                        )
                                        .foregroundColor(
                                            filtroPlataforma == plataforma ? .black : .white
                                        )
                                        .overlay(
                                            Capsule()
                                                .stroke(Color.white, lineWidth: filtroPlataforma == plataforma ? 0 : 1.5)
                                        )
                                        .clipShape(Capsule())
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                Divider()
                    .background(Color.gray.opacity(0.4))
                    .padding(.horizontal)
                
                // --- CONTENIDO / LISTA DE JUEGOS FILTRADOS ---
                if viewModel.cargando {
                    Spacer()
                    VStack(spacing: 12) {
                        ProgressView()
                            .tint(.white)
                        Text("Cargando juegos...")
                            .font(AppTypography.body)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .frame(maxWidth: .infinity)
                    Spacer()
                } else if let error = viewModel.mensajeError {
                    Spacer()
                    Text(error)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding()
                    Spacer()
                } else {
                    List(juegosFiltrados) { juego in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(juego.titulo)
                                .font(AppTypography.title2)
                                .bold()
                                .foregroundColor(.white)
                            
                            HStack {
                                Text("\(juego.genero) • \(juego.modalidad)")
                                    .font(AppTypography.body)
                                    .foregroundColor(Color(hex: "D4C5F9"))
                                
                                Spacer()
                                
                                Text(juego.plataforma)
                                    .font(.caption)
                                    .bold()
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color(hex: "FF9F76"))
                                    .foregroundColor(.black)
                                    .cornerRadius(6)
                            }
                        }
                        .padding(.vertical, 4)
                        .listRowBackground(Color(hex: "121212"))
                    }
                    .listStyle(.plain)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.obtenerJuegos()
        }
    }
}

#Preview {
    NavigationStack {
        PantallaCatalogoView()
    }
}
