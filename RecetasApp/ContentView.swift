import SwiftUI

// Dos pestañas: Recetas (API, P01) y Mis favoritas (Firestore, P04)
struct ContentView: View {
    // Un solo FavoritesViewModel para toda la app
    @State private var favorites = FavoritesViewModel()

    var body: some View {
        TabView {
            RecipesView()
                .tabItem { Label("Recetas", systemImage: "fork.knife") }
            FavoritesView()
                .tabItem { Label("Mis favoritas", systemImage: "heart") }
        }
        // Lo comparte con el detalle y con Mis favoritas
        .environment(favorites)
        // P04: enciende el listener al abrir y lo apaga con remove() al salir
        .task { favorites.startListening() }
        .onDisappear { favorites.stopListening() }
        // Muestra los errores de Firestore (por ejemplo, si las reglas rechazan)
        .alert("Error", isPresented: Binding(
            get: { favorites.errorMessage != nil },
            set: { if !$0 { favorites.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(favorites.errorMessage ?? "")
        }
    }
}
