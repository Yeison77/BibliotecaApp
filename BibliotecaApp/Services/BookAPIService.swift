import Foundation

// Errores de la API con mensajes en español para mostrar al usuario.
enum APIError: LocalizedError {
    case invalidURL
    case offline
    case badStatus(Int)
    case decoding

    var errorDescription: String? {
        switch self {
        case .invalidURL: "La dirección de la API no es válida."
        case .offline: "No hay conexión a internet."
        case .badStatus(429): "Demasiadas consultas seguidas. Espera unos segundos y vuelve a intentar."
        case .badStatus(let code): "El servidor respondió con el código \(code)."
        case .decoding: "No se pudo leer la respuesta del servidor."
        }
    }
}

// Servicio que consulta Open Library (ya listo: no lo modifiques).
// Úsalo desde tu ViewModel:  let books = try await service.searchBooks(query: "harry potter")
struct BookAPIService {
    func searchBooks(query: String) async throws -> [Book] {
        var components = URLComponents(string: "https://openlibrary.org/search.json")
        components?.queryItems = [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "fields", value: "key,title,author_name,first_publish_year,cover_i,edition_count"),
            URLQueryItem(name: "limit", value: "30")
        ]
        guard let url = components?.url else { throw APIError.invalidURL }

        // Open Library pide identificar la app en el User-Agent
        var request = URLRequest(url: url)
        request.setValue("BibliotecaApp/1.0 (CIBERTEC DAM II)", forHTTPHeaderField: "User-Agent")

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw APIError.offline
        }

        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw APIError.badStatus(http.statusCode)
        }

        do {
            let decoded = try JSONDecoder().decode(SearchResponse.self, from: data)
            return decoded.docs.map { $0.toBook() }
        } catch {
            throw APIError.decoding
        }
    }
}
