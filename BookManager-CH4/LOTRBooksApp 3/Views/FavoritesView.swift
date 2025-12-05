
import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var store: BookStore

    var body: some View {
        if store.favoriteBooks.isEmpty {
            ContentUnavailableView("No Favorites Yet",
                                   systemImage: "heart",
                                   description: Text("Tap the heart on a book in Details to add it to favorites."))
                .navigationTitle("Favorites")
        } else {
            List {
                ForEach(store.favoriteBooks) { book in
                    NavigationLink {
                        DetailView(book: store.binding(for: book))
                    } label: {
                        BookLinkItem(book: book)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Favorites")
        }
    }
}
