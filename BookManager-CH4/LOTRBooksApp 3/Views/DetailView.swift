
import SwiftUI

struct DetailView: View {
    @Binding var book: Book

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top, spacing: 16) {
                    CoverImageView(
                        coverImageName: book.coverImage,
                        coverImageData: book.coverImageData,
                        width: 100,
                        height: 140
                    )

                    VStack(alignment: .leading, spacing: 8) {
                        Text(book.title)
                            .font(.system(size: 28, weight: .bold))
                            .lineLimit(2)

                        Text("by \(book.author)")
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }

                GroupBox {
                    Text(book.description)
                        .font(.body)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } label: {
                    Text("Summary")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                GroupBox {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("My Review").font(.headline)
                            Spacer()
                            HStack(spacing: 6) {
                                Text("\(book.rating)").font(.subheadline).bold()
                                Image(systemName: "star.fill").foregroundStyle(.yellow)
                            }
                        }

                        if book.review.isEmpty {
                            Text("No review yet.").foregroundStyle(.secondary).italic()
                        } else {
                            Text(book.review).font(.body).foregroundStyle(.primary)
                        }
                    }
                } label: {
                    Text("My Rating & Review")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal)
            .padding(.top, 8)
        }
        .navigationTitle("Details")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink("Edit") { EditBookView(book: $book) }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    book.isFavorite.toggle()
                } label: {
                    Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                }
                .accessibilityLabel(book.isFavorite ? "Remove from favorites" : "Add to favorites")
            }
        }
        .background(Color(.systemGroupedBackground))
    }
}
