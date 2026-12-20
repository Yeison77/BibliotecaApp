import SwiftUI

struct ContentView: View {
    @State private var readingList = ReadingListViewModel()

    var body: some View {
        TabView {
            BooksView()
                .tabItem { Label("Libros", systemImage: "books.vertical") }

            ReadingListView()
                .tabItem { Label("Mi lista", systemImage: "bookmark") }
        }
        .environment(readingList)
        .onAppear { readingList.startListening() }
        .onDisappear { readingList.stopListening() }
    }
}
