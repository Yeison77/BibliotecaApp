import Foundation
import Observation
import FirebaseFirestore

@Observable
@MainActor
final class ReadingListViewModel {
    private(set) var items: [ReadingItem] = []
    private(set) var hasLoaded = false
    private(set) var listenError: String?
    var saveError: String?

    @ObservationIgnored private let service = ReadingListService()
    @ObservationIgnored private var listener: ListenerRegistration?
    // Books being written that the listener has not reported yet (avoids double taps).
    @ObservationIgnored private var pendingBookIds: Set<String> = []

    func isSaved(_ book: Book) -> Bool {
        pendingBookIds.contains(book.id) || items.contains { $0.bookId == book.id }
    }

    // MARK: - Real-time reading

    func startListening() {
        guard listener == nil else { return }
        listener = service.listen { [weak self] items in
            Task { @MainActor in self?.receive(items) }
        } onError: { [weak self] error in
            Task { @MainActor in self?.receiveError(error) }
        }
    }

    func stopListening() {
        listener?.remove()
        listener = nil
    }

    private func receive(_ newItems: [ReadingItem]) {
        items = newItems
        pendingBookIds.subtract(newItems.map(\.bookId))
        listenError = nil
        hasLoaded = true
    }

    private func receiveError(_ error: Error) {
        listenError = "No se pudo leer tu lista: \(error.localizedDescription)"
        hasLoaded = true
    }

    // MARK: - Writing

    func add(_ book: Book) {
        guard !isSaved(book) else { return }

        let item = ReadingItem(
            bookId: book.id,
            title: book.title,
            author: book.authorsText,
            coverURL: book.coverURL?.absoluteString,
            addedAt: Date()
        )

        pendingBookIds.insert(book.id)
        do {
            try service.add(item)
        } catch {
            pendingBookIds.remove(book.id)
            saveError = "No se pudo guardar el libro. Inténtalo de nuevo."
        }
    }
}
