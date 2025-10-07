//
// ExtendedNetworkService.swift
// Añade traceroute, portCheck, whois, networkDetails
//

import Foundation

public extension NetworkService {
    // Traceroute
    func traceroute(to host: String) async throws -> TracerouteResult {
        guard var components = URLComponents(string: "https://example.com/api/traceroute") else {
            throw NetworkServiceError.invalidURL
        }
        components.queryItems = [URLQueryItem(name: "host", value: host)]
        guard let url = components.url else { throw NetworkServiceError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        do {
            let (data, response) = try await session.data(for: req)
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                throw NetworkServiceError.invalidResponse
            }
            return try JSONDecoder().decode(TracerouteResult.self, from: data)
        } catch {
            throw NetworkServiceError.requestFailed(underlying: error)
        }
    }

    func portCheck(host: String, port: Int, timeout: Int = 5) async throws -> PortCheckResult {
        guard var components = URLComponents(string: "https://example.com/api/portcheck") else {
            throw NetworkServiceError.invalidURL
        }
        components.queryItems = [
            URLQueryItem(name: "host", value: host),
            URLQueryItem(name: "port", value: String(port))
        ]
        guard let url = components.url else { throw NetworkServiceError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        do {
            let (data, response) = try await session.data(for: req)
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                throw NetworkServiceError.invalidResponse
            }
            return try JSONDecoder().decode(PortCheckResult.self, from: data)
        } catch {
            throw NetworkServiceError.requestFailed(underlying: error)
        }
    }

    func whois(query: String) async throws -> WhoisResult {
        guard var components = URLComponents(string: "https://example.com/api/whois") else {
            throw NetworkServiceError.invalidURL
        }
        components.queryItems = [URLQueryItem(name: "q", value: query)]
        guard let url = components.url else { throw NetworkServiceError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        do {
            let (data, response) = try await session.data(for: req)
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                throw NetworkServiceError.invalidResponse
            }
            return try JSONDecoder().decode(WhoisResult.self, from: data)
        } catch {
            throw NetworkServiceError.requestFailed(underlying: error)
        }
    }

    func fetchNetworkDetails(ip: String) async throws -> NetworkDetails {
        guard var components = URLComponents(string: "https://example.com/api/networkdetails") else {
            throw NetworkServiceError.invalidURL
        }
        components.queryItems = [URLQueryItem(name: "ip", value: ip)]
        guard let url = components.url else { throw NetworkServiceError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        do {
            let (data, response) = try await session.data(for: req)
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
                throw NetworkServiceError.invalidResponse
            }
            return try JSONDecoder().decode(NetworkDetails.self, from: data)
        } catch {
            throw NetworkServiceError.requestFailed(underlying: error)
        }
    }
}
