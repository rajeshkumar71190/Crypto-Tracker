//
//  PortfolioViewModel.swift
//  Crypto
//

import Foundation
import Observation

@Observable
final class PortfolioViewModel {
    let portfolioDataStore: PortfolioDataStore
    private let searchViewModel: SearchViewModel<PortfolioDataStore>
    private(set) var loadingState: LoadingState = .idle
    var portfolioCoinSortComparator: PortfolioCoinSortComparator = .init(sortOption: .rank, order: .forward) {
        didSet {
            searchViewModel.sortCoins(using: portfolioCoinSortComparator)
        }
    }
    var searchText: String {
        get { searchViewModel.searchText }
        set { searchViewModel.searchText = newValue }
    }
    var filteredCoins: [PortfolioCoinModel] {
        searchViewModel.filteredCoins
    }
    
    init(portfolioDataStore: PortfolioDataStore) {
        self.portfolioDataStore = portfolioDataStore
        self.searchViewModel = SearchViewModel(dataStore: portfolioDataStore)
        searchViewModel.sortCoins(using: portfolioCoinSortComparator)
    }
    
    func loadIfNeeded() async {
        switch loadingState {
        case .idle, .loadingFailed(_):
            loadingState = .loading
            await loadPortfolioDataStore()
        default:
            return
        }
    }
    
    func reloadPortfolioDataStore() async {
        loadingState = .refreshing
        await loadPortfolioDataStore()
    }
    
    func loadPortfolioDataStore() async {
        do {
            try await portfolioDataStore.load()
            loadingState = .loaded
        } catch {
            if portfolioDataStore.allCoins.isEmpty {
                loadingState = .loadingFailed(error)
            } else {
                loadingState = .loaded
            }
        }
    }
}
