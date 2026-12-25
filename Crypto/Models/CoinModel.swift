//
//  CoinModel.swift
//  Crypto
//

import SwiftUI

nonisolated struct CoinModel: Identifiable, Decodable, Sendable, Hashable {
    let id: String
    let name: String
    let rank: Int
    let image: URL?
    let symbol: String
    let currentPrice: Decimal
    private let priceChangePercentage24H: Double?
    let priceChange24H: Decimal?
    let marketCap: Decimal
    let marketCapChange24H: Decimal?
    private let marketCapChangePercentage24H: Double?
    let totalVolume: Decimal
    let high24H: Decimal?
    let low24H: Decimal?
    
    var priceChangePercentage24HDecimal: Double { (priceChangePercentage24H ?? 0) / 100 }
    var marketCapChangePercentage24HDecimal: Double { (marketCapChangePercentage24H ?? 0) / 100 }
    
    enum CodingKeys: String, CodingKey {
        case id, name, image, symbol, currentPrice, priceChangePercentage24H, priceChange24H, marketCap,
             marketCapChange24H, totalVolume, high24H, low24H, marketCapChangePercentage24H
        case rank = "marketCapRank"
    }
}

extension CoinModel: SearchableCoin {
    var searchableCoin: CoinModel {
        self
    }
}
