//
//  CoinDataStore.swift
//  Crypto
//

import Foundation
import Observation

protocol SearchableCoin {
    var searchableCoin: CoinModel { get }
}

protocol SearchableCoinDataStoreProtocol {
    associatedtype Item: SearchableCoin
    
    var allCoins: [Item] { get }
}

@Observable
final class CoinDataStore: SearchableCoinDataStoreProtocol {
    private(set) var allCoins: [CoinModel] = []
    private let coinDataService: any CoinDataServiceProtocol
    
    init(coinDataService: any CoinDataServiceProtocol) {
        self.coinDataService = coinDataService
    }

    func loadCoins() async throws {
        let coins = try await coinDataService.fetchCoins()
        self.allCoins = coins
    }
}
