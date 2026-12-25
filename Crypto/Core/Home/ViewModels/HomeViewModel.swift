//
//  File.swift
//  Crypto
//

import Foundation
import Observation

@Observable
final class HomeViewModel {
    let coinDataStore: CoinDataStore
    private let searchViewModel: SearchViewModel<CoinDataStore>
    private(set) var loadingState: LoadingState = .idle
    var coinSortComparator: CoinSortComparator = .init(sortOption: .rank, order: .forward) {
        didSet {
            searchViewModel.sortCoins(using: coinSortComparator)
        }
    }
    
    var searchText: String {
        get { searchViewModel.searchText }
        set { searchViewModel.searchText = newValue }
    }
    var filteredCoins: [CoinModel] {
        searchViewModel.filteredCoins
    }
    
    init(coinDataStore: CoinDataStore) {
        self.coinDataStore = coinDataStore
        self.searchViewModel = SearchViewModel(dataStore: coinDataStore)
        searchViewModel.sortCoins(using: coinSortComparator)
    }
    
    func loadIfNeeded() async {
        switch loadingState {
        case .idle, .loadingFailed(_):
            loadingState = .loading
            await loadCoinDataStore()
        default:
            return
        }
    }
    
    func reloadCoinDataStore() async {
        loadingState = .refreshing
        await loadCoinDataStore()
    }
    
    func loadCoinDataStore() async {
        do {
            try await coinDataStore.loadCoins()
            loadingState = .loaded
        } catch {
            if coinDataStore.allCoins.isEmpty {
                loadingState = .loadingFailed(error)
            } else {
                loadingState = .loaded
            }
        }
    }
}


