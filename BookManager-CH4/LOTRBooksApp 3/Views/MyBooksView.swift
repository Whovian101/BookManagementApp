
import SwiftUI

struct MyBooksView: View {
    @EnvironmentObject var store: BookStore
    @State private var showingAddSheet = false

    var body: some View {
        List {
            ForEach(store.sortedBooks) { book in
                NavigationLink {
                    DetailView(book: store.binding(for: book))
                } label: {
                    BookLinkItem(book: book)
                }
            }
            .onDelete(perform: deleteBooks)
        }
        .listStyle(.insetGrouped)
        .navigationTitle("My Books")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { showingAddSheet = true } label: {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("Add Book")
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            AddBookSheet().environmentObject(store)
        }
    }

    private func deleteBooks(at offsets: IndexSet) {
        withAnimation {
            let idsToDelete = offsets.compactMap { store.sortedBooks[$0].id }
            store.books.removeAll { idsToDelete.contains($0.id) }
        }
    }
}
