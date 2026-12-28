//
//  CoinChartDetailModel.swift
//  Crypto
//

import Foundation

nonisolated struct CoinChartDetailModel: Decodable, Sendable {
    let prices: [ChartPoint]
    let marketCaps: [ChartPoint]
    let totalVolumes: [ChartPoint]
}

nonisolated struct ChartPoint: Decodable, Identifiable, Hashable, Sendable {
    let date: Date
    let value: Decimal?

    var id: Date { date }

    init(from decoder: Decoder) throws {
        var container = try decoder.unkeyedContainer()
        let milliseconds = try container.decode(Double.self)
        date = Date(timeIntervalSince1970: milliseconds / 1000)
        value = try container.decodeIfPresent(Decimal.self)
    }
}
