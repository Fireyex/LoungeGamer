import Foundation

struct JuegosRepository {
    static let shared = JuegosRepository()

    func listJuegos() async throws -> [Juego] {
        let respuesta: RespuestaAPI = try await ApiClient.get("index.php")
        return respuesta.data
    }
}
