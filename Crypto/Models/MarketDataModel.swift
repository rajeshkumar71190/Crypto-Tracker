//
//  MarketDataModel.swift
//  Crypto
//

import Foundation

nonisolated struct MarketDataResponse: Decodable, Sendable {
    let data: MarketDataModel
}

nonisolated struct MarketDataModel: Decodable, Sendable {
    let totalMarketCap: [String: Decimal]
    let totalVolume: [String: Decimal]
    let marketCapPercentage: [String: Double]
    private let marketCapChangePercentage24HUsd: Double
    var marketCapChangePercentage24HUsdDecimal: Double {
        marketCapChangePercentage24HUsd / 100
    }
    
    var marketCap: Decimal {
        totalMarketCap.first(where: { $0.key == Configuration.currencyCode })?.value ?? 0
    }
    
    var volume: Decimal {
        totalVolume.first { $0.key == Configuration.currencyCode }?.value ?? 0
    }
    
    var btcDominance: Double {
        (marketCapPercentage.first { $0.key == "btc" }?.value ?? 0) / 100
    }
}
