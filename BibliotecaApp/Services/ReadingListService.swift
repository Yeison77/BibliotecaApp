import Foundation
import FirebaseFirestore

// Reads and writes the "readingList" collection in Cloud Firestore.
struct ReadingListService {
    private var collection: CollectionReference {
        Firestore.firestore().collection("readingList")
    }

    func add(_ item: ReadingItem) throws {
        _ = try collection.addDocument(from: item)
    }

    // Real-time listener: most recent items first.
    func listen(onChange: @escaping ([ReadingItem]) -> Void,
                onError: @escaping (Error) -> Void) -> ListenerRegistration {
        collection
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    onError(error)
                    return
                }
                let items = snapshot?.documents.compactMap { document in
                    try? document.data(as: ReadingItem.self)
                } ?? []
                onChange(items)
            }
    }
}
