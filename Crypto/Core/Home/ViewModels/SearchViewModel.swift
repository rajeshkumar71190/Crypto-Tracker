//
//  SearchViewModel.swift
//  Crypto
//

import Foundation
import Observation

@Observable
final class SearchViewModel<Store: SearchableCoinDataStoreProtocol> {
    private let dataStore: Store
    private(set) var filteredCoins: [Store.Item] = []
    private var searchTask: Task<Void, Never>?
    private var sortComparator: any SortComparator<Store.Item>?
    
    var searchText: String = "" {
        didSet {
            searchCoins()
        }
    }

    init(dataStore: Store) {
        self.dataStore = dataStore
        observeCoinDataStore()
    }
    
    private func observeCoinDataStore() {
        withObservationTracking(options: .didSet) {
            _ = dataStore.allCoins
        } onChange: { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.observeCoinDataStore()
            }
        }
        filterCoins()
    }
    
    private func searchCoins() {
        searchTask?.cancel()
        guard !searchText.isEmpty else {
            filterCoins()
            return
        }
        
        searchTask = Task { [weak self] in
            do {
                try await Task.sleep(for: .milliseconds(300))
            } catch {
                return
            }
            guard !Task.isCancelled else { return }
            self?.filterCoins()
        }
    }
    
    private func filterCoins() {
        if searchText.isEmpty {
            filteredCoins = dataStore.allCoins
        } else {
            filteredCoins = dataStore.allCoins.filter {
                $0.searchableCoin.name.localizedCaseInsensitiveContains(searchText) ||
                $0.searchableCoin.symbol.localizedCaseInsensitiveContains(searchText) ||
                $0.searchableCoin.id.localizedCaseInsensitiveContains(searchText)
            }
        }
        sort()
    }
    
    func sortCoins(using comparator: any SortComparator<Store.Item>) {
        sortComparator = comparator
        sort()
    }
    
    private func sort() {
        if let sortComparator {
            filteredCoins.sort(using: sortComparator)
        }
    }
}
