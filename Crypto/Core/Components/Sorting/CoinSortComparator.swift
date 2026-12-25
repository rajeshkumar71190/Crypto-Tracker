//
//  CoinSortComparator.swift
//  Crypto
//

import Foundation

struct CoinSortComparator: SortComparator {
    var sortOption: CoinSortOption
    var order: SortOrder = .forward
    
    func compare(_ lhs: CoinModel, _ rhs: CoinModel) -> ComparisonResult {
        switch (sortOption, order) {
        case (.rank, .forward):
            return lhs.rank < rhs.rank ? .orderedAscending :
                   lhs.rank > rhs.rank ? .orderedDescending : .orderedSame

        case (.rank, .reverse):
            return lhs.rank > rhs.rank ? .orderedAscending :
                   lhs.rank < rhs.rank ? .orderedDescending : .orderedSame

        case (.price, .forward):
            return lhs.currentPrice < rhs.currentPrice ? .orderedAscending :
                   lhs.currentPrice > rhs.currentPrice ? .orderedDescending : .orderedSame

        case (.price, .reverse):
            return lhs.currentPrice > rhs.currentPrice ? .orderedAscending :
                   lhs.currentPrice < rhs.currentPrice ? .orderedDescending : .orderedSame
        }
    }
}
