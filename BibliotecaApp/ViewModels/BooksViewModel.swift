import Foundation
import Observation

@Observable
@MainActor
final class BooksViewModel {
    enum State {
        case loading
        case error(String)
        case loaded([Book])
    }

    static let defaultQuery = "harry potter"

    private(set) var state: State = .loading
    var searchText = ""

    @ObservationIgnored private let service = BookAPIService()

    var isLoaded: Bool {
        if case .loaded = state { return true }
        return false
    }

    // Called from .task: only hits the API if there is nothing loaded yet.
    func loadIfNeeded() async {
        guard !isLoaded else { return }
        await load(query: Self.defaultQuery)
    }

    // Retry button: repeats the last search text (or the default one).
    func retry() async {
        await search()
    }

    func search() async {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        await load(query: query.isEmpty ? Self.defaultQuery : query)
    }

    private func load(query: String) async {
        state = .loading
        do {
            let books = try await service.searchBooks(query: query)
            state = .loaded(books)
        } catch {
            // A cancelled task (view disappeared) is not a real error.
            if Task.isCancelled { return }
            state = .error(error.localizedDescription)
        }
    }
}
