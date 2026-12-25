//
//  AppDependencies.swift
//  Crypto
//
//  Created by Rajeshkumar Rajendran on 12/23/26.
//

import Foundation
import SwiftData

final class AppDependencies {
    let apiClient: APIClient
    let coinDataService: CoinDataServiceProtocol
    let portfolioDataService: PortfolioDataServiceProtocol
    let marketDataService: MarketDataServiceProtocol
    let coinDetailDataService: CoinDetailDataServiceProtocol
    let container: ModelContainer
    
    init() {
        do {
            container = try ModelContainer(for: CoinModelEntity.self)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
        let client = APIClient()
        self.apiClient = client
        self.coinDataService = CoinDataService(apiClient: client)
        self.portfolioDataService = PortfolioDataService(context: container.mainContext)
        self.marketDataService = MarketDataService(apiClient: client)
        self.coinDetailDataService = CoinDetailDataService(apiClient: client)
    }
}
