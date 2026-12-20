import SwiftUI

struct ReadingListView: View {
    @Environment(ReadingListViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Mi lista")
        }
    }

    @ViewBuilder
    private var content: some View {
        if let message = viewModel.listenError {
            ContentUnavailableView(
                "No se pudo cargar",
                systemImage: "exclamationmark.triangle",
                description: Text(message)
            )
        } else if !viewModel.hasLoaded {
            ProgressView("Cargando tu lista…")
        } else if viewModel.items.isEmpty {
            ContentUnavailableView(
                "Tu lista de lectura está vacía",
                systemImage: "bookmark",
                description: Text("Agrega libros desde el detalle en la pestaña Libros.")
            )
        } else {
            List(viewModel.items) { item in
                HStack(spacing: 12) {
                    BookCoverView(url: item.coverURL.flatMap { URL(string: $0) })
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.title)
                            .font(.headline)
                            .lineLimit(2)
                        Text(item.author)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }
                }
                .padding(.vertical, 4)
            }
        }
    }
}

#Preview {
    ReadingListView()
        .environment(ReadingListViewModel())
}
