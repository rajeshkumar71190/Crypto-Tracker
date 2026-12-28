//
//  CoinEndpoint.swift
//  Crypto
//

import Foundation

nonisolated enum CoinEndpoint {
    case price
    case markets
    case global
    case coinDetails(id: String)
    case marketChart(id: String)

    var path: String {
        switch self {
        case .price:
            "/simple/price"
        case .markets:
            "/coins/markets"
        case .global:
            "/global"
        case .coinDetails(id: let id):
            "/coins/\(id)"
        case .marketChart(id: let id):
            "/coins/\(id)/market_chart"
        }
    }
}
