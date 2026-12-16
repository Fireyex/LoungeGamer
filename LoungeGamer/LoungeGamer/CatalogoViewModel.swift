import SwiftUI
import Combine

class CatalogoViewModel: ObservableObject {
    @Published var juegos: [Juego] = []
    @Published var cargando: Bool = true
    @Published var mensajeError: String? = nil

    func obtenerJuegos() {
        guard let url = URL(string: "https://dandff.alwaysdata.net/index.php") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                self.cargando = false
                if let error = error {
                    self.mensajeError = "Error de red: \(error.localizedDescription)"
                    return
                }
                guard let data = data else {
                    self.mensajeError = "No se recibieron datos del servidor."
                    return
                }
                do {
                    let respuesta = try JSONDecoder().decode(RespuestaAPI.self, from: data)
                    self.juegos = respuesta.data
                } catch {
                    self.mensajeError = "Error al procesar JSON: \(error.localizedDescription)"
                }
            }
        }.resume()
    }
}