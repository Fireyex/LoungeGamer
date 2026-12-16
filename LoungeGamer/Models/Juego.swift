import Foundation

struct Juego: Identifiable, Codable {
    let id: Int
    let titulo: String
    let genero: String
    let modalidad: String
    let plataforma: String
}
