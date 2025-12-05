
import SwiftUI
import Combine

final class BookStore: ObservableObject {
    @Published var books: [Book] = getBooks()
    @Published var sortAscending: Bool = true

    // Binding helper by ID
    func binding(for book: Book) -> Binding<Book> {
        guard let index = books.firstIndex(where: { $0.id == book.id }) else {
            fatalError("Book not found")
        }
        return Binding(
            get: { self.books[index] },
            set: { self.books[index] = $0 }
        )
    }

    // Validation-based add
    enum AddBookError: LocalizedError {
        case missingTitle, missingAuthor, duplicateTitle, missingCover
        var errorDescription: String? {
            switch self {
            case .missingTitle: return "Title is required."
            case .missingAuthor: return "Author is required."
            case .duplicateTitle: return "A book with this title already exists."
            case .missingCover: return "Please select an asset or pick a photo for the cover."
            }
        }
    }

    func addBookIfValid(_ book: Book) -> Result<Void, AddBookError> {
        let titleNorm = book.title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let authorNorm = book.author.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !titleNorm.isEmpty else { return .failure(.missingTitle) }
        guard !authorNorm.isEmpty else { return .failure(.missingAuthor) }
        guard book.coverImageData != nil || !book.coverImage.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        else { return .failure(.missingCover) }
        guard !books.contains(where: {
            $0.title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == titleNorm
        }) else { return .failure(.duplicateTitle) }

        withAnimation { books.append(book) }
        return .success(())
    }

    var sortedBooks: [Book] {
        books.sorted {
            sortAscending ? $0.title.localizedCompare($1.title) == .orderedAscending
                          : $0.title.localizedCompare($1.title) == .orderedDescending
        }
    }

    var favoriteBooks: [Book] {
        sortedBooks.filter { $0.isFavorite }
    }
}
