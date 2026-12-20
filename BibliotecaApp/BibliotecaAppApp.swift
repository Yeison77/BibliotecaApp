import SwiftUI
import FirebaseCore

@main
struct BibliotecaAppApp: App {
    init() {
        // Conecta con el proyecto de Firebase del equipo (lee GoogleService-Info.plist).
        // Si la app se cierra al abrir, revisa que agregaste tu plist a la carpeta BibliotecaApp.
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
