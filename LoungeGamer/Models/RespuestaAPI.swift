import Foundation

struct RespuestaAPI: Codable {
    let status: String
    let data: [Juego]
}
