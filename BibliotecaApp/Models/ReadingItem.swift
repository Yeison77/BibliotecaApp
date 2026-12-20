import Foundation
import FirebaseFirestore

// Document stored in the "readingList" collection.
struct ReadingItem: Codable, Identifiable {
    @DocumentID var id: String?
    let bookId: String
    let title: String
    let author: String
    let coverURL: String?
    let addedAt: Date

    init(bookId: String, title: String, author: String, coverURL: String?, addedAt: Date) {
        self.id = nil
        self.bookId = bookId
        self.title = title
        self.author = author
        self.coverURL = coverURL
        self.addedAt = addedAt
    }
}
