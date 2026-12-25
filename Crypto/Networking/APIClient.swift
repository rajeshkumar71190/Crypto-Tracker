//
//  APIClient.swift
//  Crypto
//

import Foundation

nonisolated struct APIClient {
    let decoder: JSONDecoder
    
    init(decoder: JSONDecoder = JSONDecoder()) {
        self.decoder = decoder
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
        self.decoder.dateDecodingStrategy = .iso8601
    }
    
    @concurrent
    func send<T: Decodable & Sendable>(_ request: URLRequest) async throws -> T {
        var request = request
        request.addValue(Configuration.apiKey, forHTTPHeaderField: "x-cg-demo-api-key")
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        switch httpResponse.statusCode {
        case 200..<300:
            do {
                return try decoder.decode(T.self, from: data)
            } catch {
                print(String(data: data, encoding: .utf8)?.description ?? "")
                throw NetworkError.decodingError
            }
        default: if let errorResponse = try? JSONDecoder().decode(APIErrorResponse.self, from: data) {
            throw NetworkError.apiError(statusCode: httpResponse.statusCode, message: errorResponse.error)
        } else {
            throw NetworkError.invalidResponse
        }
        }
    }
}
