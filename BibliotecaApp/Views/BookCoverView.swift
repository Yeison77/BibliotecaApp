import SwiftUI

struct BookCoverView: View {
    let url: URL?
    var width: CGFloat = 50
    var height: CGFloat = 75

    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image.resizable().scaledToFill()
            case .failure:
                placeholder
            case .empty:
                if url == nil {
                    placeholder
                } else {
                    ProgressView()
                }
            @unknown default:
                placeholder
            }
        }
        .frame(width: width, height: height)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 6))
    }

    private var placeholder: some View {
        Image(systemName: "book.closed")
            .font(.title3)
            .foregroundStyle(.secondary)
    }
}

#Preview {
    BookCoverView(url: nil)
}
