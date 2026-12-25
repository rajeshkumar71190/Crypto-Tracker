//
//  PortfolioViewMode.swift
//  Crypto
//

import Foundation
import Observation

@Observable
final class EditPortfolioViewModel {
    
    private let searchViewModel: SearchViewModel<CoinDataStore>
    private let portfolioDataStore: PortfolioDataStore
    var searchText: String {
        get { searchViewModel.searchText }
        set { searchViewModel.searchText = newValue }
    }
    var portfolioCoins: [PortfolioCoinModel] {
        portfolioDataStore.allCoins
    }
    var filteredCoins: [CoinModel] {
        searchViewModel.filteredCoins
    }
    
    init(coinDataStore: CoinDataStore, portfolioDataStore: PortfolioDataStore) {
        self.searchViewModel = SearchViewModel(dataStore: coinDataStore)
        self.portfolioDataStore = portfolioDataStore
    }
    
    func load() async {
        do {
            try await portfolioDataStore.load()
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func save(_ coin: CoinModel, amount: Decimal) {
        do {
            try portfolioDataStore.save(coin, amount: amount)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func currentHoldings(for coin: CoinModel) -> Decimal? {
        portfolioDataStore.allCoins.first(where: { $0.coin.id == coin.id })?.currentHoldings
    }
}
