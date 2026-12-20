import SwiftUI

struct BooksView: View {
    @State private var viewModel = BooksViewModel()

    var body: some View {
        @Bindable var viewModel = viewModel

        NavigationStack {
            content
                .navigationTitle("Libros")
                .navigationDestination(for: Book.self) { book in
                    BookDetailView(book: book)
                }
                .searchable(text: $viewModel.searchText, prompt: "Buscar libros")
                .onSubmit(of: .search) {
                    Task { await viewModel.search() }
                }
                .refreshable { await viewModel.search() }
        }
        .task {
            await viewModel.loadIfNeeded()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Cargando libros…")
        case .error(let message):
            ContentUnavailableView {
                Label("No se pudieron cargar los libros", systemImage: "exclamationmark.triangle")
            } description: {
                Text(message)
            } actions: {
                Button("Reintentar") {
                    Task { await viewModel.retry() }
                }
                .buttonStyle(.borderedProminent)
            }
        case .loaded(let books):
            if books.isEmpty {
                ContentUnavailableView(
                    "Sin resultados",
                    systemImage: "magnifyingglass",
                    description: Text("Prueba con otra búsqueda.")
                )
            } else {
                List(books) { book in
                    NavigationLink(value: book) {
                        BookRowView(book: book)
                    }
                }
            }
        }
    }
}

#Preview {
    BooksView()
}
