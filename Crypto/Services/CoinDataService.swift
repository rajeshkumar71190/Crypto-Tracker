//
//  CoinDataService.swift
//  Crypto
//

import Foundation

nonisolated protocol CoinDataServiceProtocol {
    func fetchCoins() async throws -> [CoinModel]
    func fetchCoins(for ids: [String]) async throws -> [CoinModel]
}

nonisolated struct CoinDataService: CoinDataServiceProtocol {
    let apiClient: APIClient
    
    func fetchCoins() async throws -> [CoinModel] {
        let url = try URLBuilder()
            .path(CoinEndpoint.markets)
            .query("vs_currency", value: Configuration.currencyCode)
            .query("order", value: "market_cap_desc")
            .query("per_page", value: "250")
            .query("page", value: "1")
            .build()
        let request = URLRequest(url: url)
        return try await apiClient.send(request)
    }
    
    func fetchCoins(for ids: [String]) async throws -> [CoinModel] {
        let url = try URLBuilder()
            .path(CoinEndpoint.markets)
            .query("vs_currency", value: Configuration.currencyCode)
            .query("ids", value: ids.joined(separator: ","))
            .query("per_page", value: "\(ids.count)")
            .build()
        let request = URLRequest(url: url)
        return try await apiClient.send(request)
    }
}

nonisolated enum Configuration {
    static let baseURL: String = "https://api.coingecko.com/api/v3"
    static let currencyCode: String = "usd"
    static let apiKey: String = {
        if let key = Bundle.main.object(forInfoDictionaryKey: "COINGECKODEMOAPIKEY") as? String,
           !key.isEmpty {
            return key
        } else {
            fatalError("Missing COINGECKODEMOAPIKEY, Check Secrets.xcconfig.")
        }
    }()
}

nonisolated struct APIErrorResponse: Decodable, Sendable{
    let error: String
}

nonisolated enum NetworkError: Error {
    case invalidResponse
    case decodingError
    case apiError(statusCode: Int, message: String)
}
