import SwiftUI

struct BookDetailView: View {
    let book: Book
    @Environment(ReadingListViewModel.self) private var readingList

    private var isSaved: Bool { readingList.isSaved(book) }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                BookCoverView(url: book.coverURL, width: 160, height: 240)

                Text(book.title)
                    .font(.title2.bold())
                    .multilineTextAlignment(.center)

                Text(book.authorsText)
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                VStack(spacing: 0) {
                    infoRow("Año de publicación", value: book.yearText)
                    Divider()
                    infoRow("Número de ediciones", value: "\(book.editionCount)")
                }
                .padding(.horizontal)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Button {
                    readingList.add(book)
                } label: {
                    Label(
                        isSaved ? "En mi lista" : "Agregar a mi lista de lectura",
                        systemImage: isSaved ? "checkmark.circle.fill" : "plus.circle.fill"
                    )
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .tint(isSaved ? .green : .accentColor)
                .disabled(isSaved)
            }
            .padding()
        }
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
        .alert("No se pudo guardar", isPresented: saveErrorBinding) {
            Button("Aceptar", role: .cancel) {}
        } message: {
            Text(readingList.saveError ?? "")
        }
    }

    private var saveErrorBinding: Binding<Bool> {
        Binding(
            get: { readingList.saveError != nil },
            set: { if !$0 { readingList.saveError = nil } }
        )
    }

    private func infoRow(_ title: String, value: String) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(value).foregroundStyle(.secondary)
        }
        .padding(.vertical, 12)
    }
}

#Preview {
    NavigationStack {
        BookDetailView(book: SampleBooks.all[0])
    }
    .environment(ReadingListViewModel())
}
