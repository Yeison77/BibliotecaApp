# Biblioteca App · Evaluación final (EF) · Aula 2

App iOS (SwiftUI + MVVM, iOS 17) que busca libros en la API pública de [Open Library](https://openlibrary.org/developers/api) y permite armar una lista de lectura personal sincronizada en tiempo real con Cloud Firestore.

## Integrantes

| Código | Apellidos y nombres |
|i202508283|Acevedo Galeano Yeison Stiven
|i202508467|Renato Alcantara Diego
|i202507534|Tacuchi Gonzales Oliver
|i201915736|Zavala Trejo Renzo
## Funcionalidades

- **Libros**: búsqueda inicial «harry potter», estados de carga / error (con «Reintentar») / datos, y búsqueda con `.searchable`.
- **Detalle**: portada, título, autores, año de publicación y número de ediciones.
- **Guardar**: botón «Agregar a mi lista de lectura» (`addDocument(from:)`) que cambia a «En mi lista» y evita duplicados.
- **Mi lista**: lectura en tiempo real con `addSnapshotListener`, ordenada por `addedAt` descendente; el listener se quita con `remove()`.
- **Reglas de seguridad**: `firestore.rules` valida los campos en la creación y bloquea ediciones y borrados.

## Arquitectura (MVVM)

```
BibliotecaApp/
├── Models/        Book, BookDTO (ya incluidos), ReadingItem (Firestore)
├── Services/      BookAPIService (Open Library), ReadingListService (Firestore)
├── ViewModels/    BooksViewModel, ReadingListViewModel
├── Views/         BooksView, BookDetailView, ReadingListView, BookRowView, BookCoverView
└── Data/          SampleBooks (datos para #Preview)
```

## Cómo ejecutar

1. Agrega el `GoogleService-Info.plist` del proyecto Firebase del equipo a la carpeta `BibliotecaApp` (bundle ID `pe.edu.cibertec.BibliotecaApp`).
2. Abre `BibliotecaApp.xcodeproj` con Xcode 16 o posterior y espera a que se descargue `firebase-ios-sdk 11.15.0`.
3. Ejecuta con ⌘R.
4. Publica el contenido de `firestore.rules` en Firebase Console → Firestore Database → Reglas.

## Compilación automática

El flujo `.github/workflows/compilar.yml` compila el proyecto en GitHub Actions en cada push.
