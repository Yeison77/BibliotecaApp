import Foundation

// Datos de ejemplo para los #Preview (sin internet, sin portadas).
enum SampleBooks {
    static let all: [Book] = [
        Book(id: "/works/OL82563W", title: "Harry Potter and the Philosopher's Stone", authors: ["J. K. Rowling"],
             firstPublishYear: 1997, editionCount: 120, coverURL: nil),
        Book(id: "/works/OL20600W", title: "Gulliver's Travels", authors: ["Jonathan Swift"],
             firstPublishYear: 1726, editionCount: 1810, coverURL: nil),
        Book(id: "/works/OL3260491W", title: "Waterland", authors: ["Graham Swift"],
             firstPublishYear: 1983, editionCount: 34, coverURL: nil)
    ]
}
