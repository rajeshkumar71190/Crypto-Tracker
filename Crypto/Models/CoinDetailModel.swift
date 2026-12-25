//
//  CoinDetailModel.swift
//  Crypto
//

import Foundation

nonisolated struct CoinDetailModel: Decodable, Identifiable, Sendable {
    let id: String
    let symbol: String
    let name: String
    let blockTimeInMinutes: Int
    let hashingAlgorithm: String?
    let categories: [String]
    let description: Description
    let links: Links
}

nonisolated struct Links: Decodable, Sendable {
    let homepage: [URL]
    let subredditUrl: URL?
}

nonisolated struct Description: Decodable, Sendable {
    let en: String
}
