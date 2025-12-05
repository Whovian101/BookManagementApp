
import SwiftUI

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .previewDisplayName("Main App")
    }
}

struct MyBooksView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            MyBooksView().environmentObject(BookStore())
        }
        .previewDisplayName("My Books")
    }
}

struct FavoritesView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            FavoritesView().environmentObject(BookStore())
        }
        .previewDisplayName("Favorites")
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            SettingsView().environmentObject(BookStore())
        }
        .previewDisplayName("Settings")
    }
}

struct DetailView_Previews: PreviewProvider {
    @State static var book = Book.sampleFOTR
    static var previews: some View {
        NavigationStack {
            DetailView(book: $book)
        }
        .previewDisplayName("Book Details")
    }
}

struct EditBookView_Previews: PreviewProvider {
    @State static var book = Book.sampleFOTR
    static var previews: some View {
        NavigationStack {
            EditBookView(book: $book)
        }
        .previewDisplayName("Edit Book")
    }
}

struct AddBookSheet_Previews2: PreviewProvider {
    static var previews: some View {
        AddBookSheet().environmentObject(BookStore())
            .previewDisplayName("Add Book")
    }
}
