
import Foundation

struct Book: Identifiable, Codable, Hashable {
    let id: UUID
    var title: String
    var author: String

    /// Asset name (e.g., "lotr_fellowship"). Used if no custom photo is provided.
    var coverImage: String

    /// Optional raw image data for a custom cover picked by the user.
    var coverImageData: Data?

    var description: String
    var rating: Int       // 0...5
    var review: String
    var isFavorite: Bool

    init(
        id: UUID = UUID(),
        title: String,
        author: String,
        coverImage: String,
        description: String,
        rating: Int = 0,
        review: String = "",
        coverImageData: Data? = nil,
        isFavorite: Bool = false
    ) {
        self.id = id
        self.title = title
        self.author = author
        self.coverImage = coverImage
        self.coverImageData = coverImageData
        self.description = description
        self.rating = max(0, min(5, rating))
        self.review = review
        self.isFavorite = isFavorite
    }
}

// Sample for previews
extension Book {
    static let sampleFOTR = Book(
        title: "The Fellowship of the Ring",
        author: "J.R.R. Tolkien",
        coverImage: "lotr_fellowship",
        description: "The first book in the trilogy.",
        rating: 4,
        review: "A classic tale of good vs evil, a little slow at first but very rewarding."
    )
}
