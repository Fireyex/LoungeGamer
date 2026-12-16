import Foundation

enum ApiClient {
    static func get<T: Decodable>(_ recurso: String) async throws -> T {
        guard let url = URL(string: AppConfig.API_URL + recurso) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}
