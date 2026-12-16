import Observation

@Observable
final class CatalogoViewModel {
    private(set) var estado: LoadState<[Juego]> = .loading

    private let repository: JuegosRepository

    init(_repository: JuegosRepository = JuegosRepository()) {
        self.repository = _repository
    }

    func getJuegos() async {
        estado = .loading

        do {
            estado = .loaded(try await repository.listJuegos())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los juegos")
        }
    }
}
