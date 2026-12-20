import Foundation

// Modelo que usa la app (ya listo: no lo modifiques).
struct Book: Identifiable, Hashable {
    let id: String             // por ejemplo "/works/OL20600W"
    let title: String
    let authors: [String]
    let firstPublishYear: Int?
    let editionCount: Int
    let coverURL: URL?

    // Autores en una sola línea, por ejemplo "J. K. Rowling"
    var authorsText: String {
        authors.isEmpty ? "Autor desconocido" : authors.joined(separator: ", ")
    }

    var yearText: String {
        firstPublishYear.map(String.init) ?? "—"
    }
}
