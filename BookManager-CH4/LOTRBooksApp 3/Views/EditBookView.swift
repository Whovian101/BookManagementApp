
import SwiftUI
import PhotosUI

struct EditBookView: View {
    @Binding var book: Book
    @Environment(\.dismiss) private var dismiss
    @State private var selectedPhotoItem: PhotosPickerItem?

    var body: some View {
        Form {
            Section("Cover") {
                PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                    HStack {
                        Image(systemName: "photo.on.rectangle")
                        Text("Replace Cover Photo")
                    }
                }
                .onChange(of: selectedPhotoItem) { item in
                    Task {
                        guard let item = item else { return }
                        if let data = try? await item.loadTransferable(type: Data.self) {
                            book.coverImageData = data
                        }
                    }
                }

                CoverImageView(
                    coverImageName: book.coverImage,
                    coverImageData: book.coverImageData,
                    height: 140
                )

                TextField("Asset name (e.g., lotr_fellowship)", text: $book.coverImage)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
            }

            Section("Book Details") {
                TextField("Title", text: $book.title)
                TextField("Author", text: $book.author)
                TextField("Summary", text: $book.description, axis: .vertical)
                    .lineLimit(3...8)
            }

            Section("My Rating & Review") {
                LabeledContent("Rating") {
                    Stepper(value: $book.rating, in: 0...5) {
                        Text("\(book.rating)").font(.body.bold())
                    }
                }
                StarRatingView(rating: $book.rating, editable: true, size: 20)
                TextField("Write your review…", text: $book.review, axis: .vertical)
                    .lineLimit(4...10)
            }
        }
        .navigationTitle("Edit Book")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") { dismiss() }
                    .font(.body.bold())
            }
        }
    }
}
