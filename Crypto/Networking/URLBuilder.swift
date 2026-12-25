//
//  URLBuilder.swift
//  Crypto
//

import Foundation

nonisolated struct URLBuilder {
    private var components: URLComponents

    init() throws {
        guard let components = URLComponents(string: Configuration.baseURL) else {
            throw URLError(.badURL)
        }
        self.components = components
    }

    func path(_ endpoint: CoinEndpoint) -> URLBuilder {
        var builder = self
        builder.components.path += endpoint.path
        return builder
    }

    func query(_ name: String, value: String) -> URLBuilder {
        var builder = self

        var items = builder.components.queryItems ?? []
        items.append(URLQueryItem(name: name, value: value))
        builder.components.queryItems = items

        return builder
    }

    func build() throws -> URL {
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        return url
    }
}
