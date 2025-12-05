
import SwiftUI

struct BookLinkItem: View {
    let book: Book

    var body: some View {
        HStack(spacing: 12) {
            CoverImageView(
                coverImageName: book.coverImage,
                coverImageData: book.coverImageData,
                width: 48,
                height: 68,
                cornerRadius: 6
            )

            VStack(alignment: .leading, spacing: 4) {
                Text(book.title)
                    .font(.headline)
                    .lineLimit(2)

                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 6) {
                    if book.rating > 0 {
                        Image(systemName: "star.fill").foregroundStyle(.yellow)
                        Text("\(book.rating)").font(.caption.bold()).foregroundStyle(.secondary)
                    }
                    if book.isFavorite {
                        Image(systemName: "heart.fill").foregroundStyle(.pink)
                    }
                }
            }
            Spacer()
        }
        .padding(.vertical, 6)
    }
}
