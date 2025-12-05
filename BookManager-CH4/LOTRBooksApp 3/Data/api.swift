
import Foundation

func getBooks() -> [Book] {
    [
        Book(
            title: "The Fellowship of the Ring",
            author: "J.R.R. Tolkien",
            coverImage: "lotr_fellowship",
            description: "The first book in the trilogy.",
            rating: 4,
            review: "A classic tale of good vs evil, a little slow at first but very rewarding."
        ),
        Book(
            title: "The Two Towers",
            author: "J.R.R. Tolkien",
            coverImage: "lotr_towers",
            description: "The second book in the trilogy.",
            rating: 5,
            review: "Epic battles and deep character development."
        ),
        Book(
            title: "The Return of the King",
            author: "J.R.R. Tolkien",
            coverImage: "lotr_king",
            description: "The final book in the trilogy.",
            rating: 5,
            review: "A powerful conclusion to an unforgettable saga."
        )
    ]
}
