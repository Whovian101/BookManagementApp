
import SwiftUI
import PhotosUI

struct AddBookSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var store: BookStore

    // Form fields
    @State private var title: String = ""
    @State private var author: String = ""
    @State private var description: String = ""
    @State private var coverImage: String = ""  // asset name optional if photo provided
    @State private var rating: Int = 0
    @State private var review: String = ""

    // Photos picker
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var pickedImageData: Data?

    // Alert
    @State private var showAlert = false
    @State private var alertMessage = ""

    private let knownAssets = ["lotr_fellowship", "lotr_towers", "lotr_king"]

    var body: some View {
        NavigationStack {
            Form {
                // Required fields
                Section("Required") {
                    TextField("Title", text: $title)
                        .textInputAutocapitalization(.words)
                        .submitLabel(.done)

                    TextField("Author", text: $author)
                        .textInputAutocapitalization(.words)
                        .submitLabel(.done)

                    if !titleError.isEmpty { Text(titleError).foregroundStyle(.red) }
                    if !authorError.isEmpty { Text(authorError).foregroundStyle(.red) }
                    if isDuplicateTitle {
                        Text("A book with this title already exists. Choose a different title.")
                            .foregroundStyle(.red)
                    }
                }

                // Cover selection
                Section("Cover") {
                    Picker("Asset", selection: $coverImage) {
                        Text("— Select Asset —").tag("")
                        ForEach(knownAssets, id: \.self) { name in
                            Text(name).tag(name)
                        }
                    }

                    PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                        HStack {
                            Image(systemName: "photo.on.rectangle")
                            Text("Pick a photo")
                        }
                    }
                    // ✅ iOS 17 onChange variant—no deprecation
                    .onChange(of: selectedPhotoItem) { newItem in
                        Task {
                            guard let item = newItem else { return }
                            if let data = try? await item.loadTransferable(type: Data.self) {
                                pickedImageData = data
                            }
                        }
                    }

                    HStack(spacing: 12) {
                        if let data = pickedImageData, let ui = UIImage(data: data) {
                            Image(uiImage: ui)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 100)
                                .cornerRadius(8)
                                .shadow(radius: 2)
                        } else if !coverImage.isEmpty {
                            Image(coverImage)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 100)
                                .cornerRadius(8)
                                .shadow(radius: 2)
                        } else {
                            Image(systemName: "photo")
                                .font(.system(size: 28))
                                .foregroundStyle(.secondary)
                            Text("No cover selected")
                                .foregroundStyle(.secondary)
                        }
                    }

                    if !coverError.isEmpty {
                        Text(coverError).foregroundStyle(.red)
                    }
                }

                // Optional details
                Section("Optional Details") {
                    TextField("Summary", text: $description, axis: .vertical)
                        .lineLimit(3...8)

                    LabeledContent("Rating") {
                        Stepper(value: $rating, in: 0...5) {
                            Text("\(rating)").bold()
                        }
                    }

                    TextField("Write your review…", text: $review, axis: .vertical)
                        .lineLimit(3...8)
                }
            }
            .navigationTitle("Add Book")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!isValid) // ✅ disabled until valid
                }
            }
            .alert("Cannot Add Book", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: { Text(alertMessage) }
        }
    }

    // MARK: - Validation

    private var normalizedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
    private var normalizedAuthor: String {
        author.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var titleError: String { normalizedTitle.isEmpty ? "Title is required." : "" }
    private var authorError: String { normalizedAuthor.isEmpty ? "Author is required." : "" }

    private var hasCover: Bool { pickedImageData != nil || !coverImage.isEmpty }
    private var coverError: String { hasCover ? "" : "Please select an asset or pick a photo." }

    private var isDuplicateTitle: Bool {
        store.books.contains {
            $0.title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == normalizedTitle
        }
    }

    private var isValid: Bool {
        !normalizedTitle.isEmpty &&
        !normalizedAuthor.isEmpty &&
        !isDuplicateTitle &&
        hasCover
    }

    // MARK: - Save

    private func save() {
        let newBook = Book(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            author: author.trimmingCharacters(in: .whitespacesAndNewlines),
            coverImage: coverImage.isEmpty ? "" : coverImage,
            description: description,
            rating: rating,
            review: review,
            coverImageData: pickedImageData,
            isFavorite: false
        )

        switch store.addBookIfValid(newBook) {
        case .success:
            dismiss()
        case .failure(let err):
            alertMessage = err.localizedDescription ?? "Unknown error"
            showAlert = true
        }
    }
}

struct AddBookSheet_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            AddBookSheet().environmentObject(BookStore())
        }
    }
}
