import SwiftUI

struct PantallaCatalogoView: View {
    @State private var viewModel = CatalogoViewModel()
    @State private var filtroPlataforma: String = "Todos"

    let plataformasDisponibles = ["Todos", "PC", "PS5", "Switch", "Android / iOS"]

    private var juegosFiltrados: [Juego] {
        guard case .loaded(let juegos) = viewModel.estado else {
            return []
        }

        if filtroPlataforma == "Todos" {
            return juegos
        } else {
            return juegos.filter { $0.plataforma.contains(filtroPlataforma) }
        }
    }

    var body: some View {
        ZStack {
            Color(hex: "121212")
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {
                // Título principal
                Text("Filtro de Catálogo")
                    .font(AppTypography.title)
                    .bold()
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    .padding(.top, 10)

                // Filtros por plataforma
                VStack(alignment: .leading, spacing: 12) {
                    Text("Dispositivos")
                        .font(AppTypography.title2)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.horizontal)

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
                                            filtroPlataforma == plataforma
                                            ? Color(hex: "FAF089")
                                            : Color.clear
                                        )
                                        .foregroundColor(
                                            filtroPlataforma == plataforma ? .black : .white
                                        )
                                        .overlay(
                                            Capsule()
                                                .stroke(
                                                    Color.white,
                                                    lineWidth: filtroPlataforma == plataforma ? 0 : 1.5
                                                )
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

                // Contenido según el estado de carga
                Group {
                    switch viewModel.estado {
                    case .loading:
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

                    case .failed(let mensaje):
                        Spacer()
                        Text(mensaje)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding()
                        Spacer()

                    case .loaded:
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
        }
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.getJuegos()
        }
    }
}

#Preview {
    NavigationStack {
        PantallaCatalogoView()
    }
}
