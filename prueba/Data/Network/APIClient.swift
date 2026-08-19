import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case statusCode(Int)
    case decoding(Error)
    case unknown(Error)
}

final class APIClient {
    static let shared = APIClient()

    private let baseURL = "https://api.tubackend.com/v1"
    private let session: URLSession

    private init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 30
        session = URLSession(configuration: config)
    }

    func get<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T {
        let request = try buildRequest(endpoint, method: "GET")
        return try await perform(request)
    }

    func post<Body: Encodable, T: Decodable>(_ endpoint: APIEndpoint, body: Body) async throws -> T {
        var request = try buildRequest(endpoint, method: "POST")
        request.httpBody = try JSONEncoder().encode(body)
        return try await perform(request)
    }

    func postVoid<Body: Encodable>(_ endpoint: APIEndpoint, body: Body) async throws {
        var request = try buildRequest(endpoint, method: "POST")
        request.httpBody = try JSONEncoder().encode(body)
        let (_, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw APIError.invalidResponse }
        guard (200..<300).contains(http.statusCode) else { throw APIError.statusCode(http.statusCode) }
    }

    private func buildRequest(_ endpoint: APIEndpoint, method: String) throws -> URLRequest {
        guard let url = URL(string: baseURL + endpoint.path) else { throw APIError.invalidURL }
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        // TODO: agregar token de autenticación
        // request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        return request
    }

    private func perform<T: Decodable>(_ request: URLRequest) async throws -> T {
        do {
            let (data, response) = try await session.data(for: request)
            guard let http = response as? HTTPURLResponse else { throw APIError.invalidResponse }
            guard (200..<300).contains(http.statusCode) else { throw APIError.statusCode(http.statusCode) }
            return try JSONDecoder().decode(T.self, from: data)
        } catch let error as APIError {
            throw error
        } catch let error as DecodingError {
            throw APIError.decoding(error)
        } catch {
            throw APIError.unknown(error)
        }
    }
}
