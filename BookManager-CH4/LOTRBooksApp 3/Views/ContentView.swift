
import SwiftUI

struct ContentView: View {
    @StateObject private var store = BookStore()

    var body: some View {
        TabView {
            NavigationStack {
                MyBooksView()
                    .environmentObject(store)
            }
            .tabItem {
                Image(systemName: "books.vertical")
                Text("My Books")
            }

            NavigationStack {
                FavoritesView()
                    .environmentObject(store)
            }
            .tabItem {
                Image(systemName: "heart")
                Text("Favorites")
            }

            NavigationStack {
                SettingsView()
                    .environmentObject(store)
            }
            .tabItem {
                Image(systemName: "gearshape")
                Text("Settings")
            }
        }
    }
}
