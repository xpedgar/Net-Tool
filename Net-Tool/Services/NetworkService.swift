//
// NetworkService.swift
// Servicio de red con async/await
//

import Foundation

public enum NetworkServiceError: Error {
    case invalidURL
    case requestFailed(underlying: Error)
    case invalidResponse
    case decodingError(underlying: Error)
    case unsupportedOperation(String)
}

public protocol NetworkServiceProtocol {
    func ping(host: String, attempts: Int) async throws -> PingStatistics
    // otros métodos (traceroute, whois, portCheck) pueden añadirse aquí
}

public final class NetworkService: NetworkServiceProtocol {
    public static let shared = NetworkService()
    private let session: URLSession

    private init(configuration: URLSessionConfiguration = .default) {
        configuration.timeoutIntervalForRequest = 15
        configuration.timeoutIntervalForResource = 60
        self.session = URLSession(configuration: configuration)
    }

    // Nota:
    // iOS no permite sockets raw ICMP en la API pública para enviar pings "nativos".
    // Muchas apps usan soluciones de servidor web (APIs que realizan el ping por ti)
    // o utilizan libs que ejecutan ping vía permisos especiales.
    // Aquí añadimos una implementación simple que llama a una API HTTP pública
    // que devuelva resultados de ping en JSON. Si prefieres que la app haga pings
    // localmente, necesitaremos integrar una librería nativa y ajustar entitlements.

    public func ping(host: String, attempts: Int = 4) async throws -> PingStatistics {
        // Ejemplo: usar un endpoint hipotético /api/ping?host=...&count=...
        // Aquí construimos la llamada de modo genérico; en tu proyecto actual
        // cambia la URL por la que usabas (p. ej. tu backend o ip-api.com).
        guard var components = URLComponents(string: "https://example.com/api/ping") else {
            throw NetworkServiceError.invalidURL
        }
        components.queryItems = [
            URLQueryItem(name: "host", value: host),
            URLQueryItem(name: "count", value: String(attempts))
        ]
        guard let url = components.url else { throw NetworkServiceError.invalidURL }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        do {
            let (data, response) = try await session.data(for: request)
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                throw NetworkServiceError.invalidResponse
            }
            // Intentamos decodificar una respuesta en formato PingStatistics
            let decoder = JSONDecoder()
            do {
                let stats = try decoder.decode(PingStatistics.self, from: data)
                return stats
            } catch {
                // Si la API retorna otro formato, aquí debes mapear manualmente.
                throw NetworkServiceError.decodingError(underlying: error)
            }
        } catch {
            throw NetworkServiceError.requestFailed(underlying: error)
        }
    }
}
