
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: BookStore

    // Persisted across launches
    @AppStorage("darkMode") private var darkMode = false
    @AppStorage("sortAscending") private var sortAscending = true

    var body: some View {
        Form {
            Section("Appearance") {
                Toggle("Dark Mode (demo)", isOn: $darkMode)
                // ✅ New onChange signature (zero-parameter or newValue) — no deprecation
                .onChange(of: darkMode) {
                    // If you want app-wide dark mode, wire to Appearance at app root (see section 3)
                }

                Text("You can enable app-wide dark mode via Appearance in App root.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            Section("Sorting") {
                Toggle("Sort A → Z", isOn: $sortAscending)
                .onChange(of: sortAscending) { newValue in
                    store.sortAscending = newValue
                }

                Text("A → Z toggles the book list order.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            Section("About") {
                Text("LOTR Books App")
                Text("SwiftUI demo with rating, review, favorites, and custom covers.")
                    .foregroundStyle(.secondary)
            }
        }
        .onAppear {
            // Keep store in sync with persisted setting
            store.sortAscending = sortAscending
        }
        .navigationTitle("Settings")
    }
}
