//
//  PortfolioDataStore.swift
//  Crypto
//

import Foundation
import Observation

@Observable
final class PortfolioDataStore: SearchableCoinDataStoreProtocol {
    private(set) var allCoins: [PortfolioCoinModel] = []
    private let portfolioDataService: any PortfolioDataServiceProtocol
    private let coinDataService: any CoinDataServiceProtocol
    private var savedPortfolioEntities: [CoinModelEntity] = []
    
    init(coinDataService: any CoinDataServiceProtocol, portfolioDataService: any PortfolioDataServiceProtocol) {
        self.coinDataService = coinDataService
        self.portfolioDataService = portfolioDataService
    }

    func load() async throws {
        savedPortfolioEntities = try portfolioDataService.getPortfolio()
        
        try await loadCoinsData()
    }

    private func loadCoinsData() async throws {
        let ids = savedPortfolioEntities.map { $0.id }
        guard !ids.isEmpty else {
            allCoins = []
            return
        }
        let holdingsDict = Dictionary(uniqueKeysWithValues: savedPortfolioEntities.map { ($0.id, $0.currentHoldings) })
        self.allCoins = try await coinDataService.fetchCoins(for: ids)
            .compactMap { coin in
                holdingsDict[coin.id].map { PortfolioCoinModel(coin: coin, currentHoldings: $0) }
            }
    }
    
    func save(_ coin: CoinModel, amount: Decimal) throws {
        if let entity = savedPortfolioEntities.first(where: { $0.id == coin.id }) {
            if amount > 0 {
                savedPortfolioEntities = try portfolioDataService.update(entity, amount: amount)
            } else {
                savedPortfolioEntities = try portfolioDataService.delete(entity)
            }
        } else {
            savedPortfolioEntities = try portfolioDataService.add(coin, amount: amount)
        }
        Task {
            do {
                try await loadCoinsData()
            } catch {
                print(error.localizedDescription)
            }
        }
    }
}
