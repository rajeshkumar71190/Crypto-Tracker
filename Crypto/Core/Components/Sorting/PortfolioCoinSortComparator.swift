//
//  CoinSortComparator.swift
//  Crypto
//

import Foundation

struct PortfolioCoinSortComparator: SortComparator {
    var sortOption: PortfolioCoinSortOption
    var order: SortOrder = .forward
    
    func compare(_ lhs: PortfolioCoinModel, _ rhs: PortfolioCoinModel) -> ComparisonResult {
        switch (sortOption, order) {
        case (.rank, .forward):
            return lhs.coin.rank < rhs.coin.rank ? .orderedAscending :
                   lhs.coin.rank > rhs.coin.rank ? .orderedDescending : .orderedSame

        case (.rank, .reverse):
            return lhs.coin.rank > rhs.coin.rank ? .orderedAscending :
                   lhs.coin.rank < rhs.coin.rank ? .orderedDescending : .orderedSame
        
        case (.holdings, .forward):
            return lhs.currentHoldingsValue < rhs.currentHoldingsValue ? .orderedAscending :
                   lhs.currentHoldingsValue > rhs.currentHoldingsValue ? .orderedDescending : .orderedSame
            
        case (.holdings, .reverse):
            return lhs.currentHoldingsValue > rhs.currentHoldingsValue ? .orderedAscending :
                   lhs.currentHoldingsValue < rhs.currentHoldingsValue ? .orderedDescending : .orderedSame
            
        case (.price, .forward):
            return lhs.coin.currentPrice < rhs.coin.currentPrice ? .orderedAscending :
                   lhs.coin.currentPrice > rhs.coin.currentPrice ? .orderedDescending : .orderedSame

        case (.price, .reverse):
            return lhs.coin.currentPrice > rhs.coin.currentPrice ? .orderedAscending :
                   lhs.coin.currentPrice < rhs.coin.currentPrice ? .orderedDescending : .orderedSame
        }
    }
    
}
