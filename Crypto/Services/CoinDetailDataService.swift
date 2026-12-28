//
//  CoinDetailDataService.swift
//  Crypto
//
//  Created by Rajeshkumar Rajendran on 12/20/26.
//

import Foundation

nonisolated protocol CoinDetailDataServiceProtocol {
    func getCoinDetails(for id: String) async throws -> CoinDetailModel
    func getCoinChartDetails(for id: String, range: ChartRange) async throws -> CoinChartDetailModel
}

nonisolated struct CoinDetailDataService: CoinDetailDataServiceProtocol {
    let apiClient: APIClient
    
    func getCoinDetails(for id: String) async throws -> CoinDetailModel {
        let url = try URLBuilder()
            .path(.coinDetails(id: id))
            .query("localization", value: "false")
            .query("tickers", value: "false")
            .query("market_data", value: "false")
            .query("community_data", value: "false")
            .query("developer_data", value: "false")
            .query("sparkline", value: "false")
            .build()
        let request = URLRequest(url: url)
        return try await apiClient.send(request)
    }
    
    func getCoinChartDetails(for id: String, range: ChartRange) async throws -> CoinChartDetailModel {
        let url = try URLBuilder()
            .path(.marketChrat(id: id))
            .query("vs_currency", value: Configuration.currencyCode)
            .query("days", value: range.days)
            .build()
        let request = URLRequest(url: url)
        return try await apiClient.send(request)
    }
}
