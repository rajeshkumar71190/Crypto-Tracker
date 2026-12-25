//
//  PortfolioCoinModel.swift
//  Crypto
//
//  Created by Rajeshkumar Rajendran on 12/19/26.
//

import Foundation

nonisolated struct PortfolioCoinModel: Identifiable, Sendable, Hashable {
    let coin: CoinModel
    let currentHoldings: Decimal
    var currentHoldingsValue: Decimal { currentHoldings * coin.currentPrice }
    var id: String { coin.id }
}

extension PortfolioCoinModel: SearchableCoin {
    var searchableCoin: CoinModel {
        self.coin
    }
}
