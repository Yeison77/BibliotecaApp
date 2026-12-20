import Foundation

// DTOs de la API de Open Library (ya listos: no los modifiques).
// GET https://openlibrary.org/search.json?q=harry+potter&fields=key,title,author_name,first_publish_year,cover_i,edition_count&limit=30
// Respuesta: { "numFound": 1234, "docs": [ { "key": "/works/OL82563W", "title": "...", "cover_i": 10521270, ... } ] }

struct SearchResponse: Decodable {
    let docs: [BookDTO]
}

struct BookDTO: Decodable {
    let key: String
    let title: String
    let authorName: [String]?
    let firstPublishYear: Int?
    let coverId: Int?
    let editionCount: Int?

    enum CodingKeys: String, CodingKey {
        case key, title
        case authorName = "author_name"
        case firstPublishYear = "first_publish_year"
        case coverId = "cover_i"
        case editionCount = "edition_count"
    }

    // DTO → modelo de la app.
    // La portada no viene como URL: se arma con cover_i.
    func toBook() -> Book {
        Book(
            id: key,
            title: title,
            authors: authorName ?? [],
            firstPublishYear: firstPublishYear,
            editionCount: editionCount ?? 0,
            coverURL: coverId.flatMap { URL(string: "https://covers.openlibrary.org/b/id/\($0)-M.jpg") }
        )
    }
}
