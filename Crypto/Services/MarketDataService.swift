//
//  MarketDataService.swift
//  Crypto
//

import Foundation

nonisolated protocol MarketDataServiceProtocol {
    func fetchMarketData() async throws -> MarketDataModel
}

nonisolated struct MarketDataService: MarketDataServiceProtocol {
    let apiClient: APIClient
    
    func fetchMarketData() async throws -> MarketDataModel {
        let url = try URLBuilder()
            .path(.global)
            .build()
        let request = URLRequest(url: url)
        let response: MarketDataResponse = try await apiClient.send(request)
        return response.data
    }
}
