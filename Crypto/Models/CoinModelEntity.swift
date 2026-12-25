//
//  CoinModelEntity.swift
//  Crypto
//

import SwiftData
import Foundation

@Model
final class CoinModelEntity {
    @Attribute(.unique) var id: String
    var currentHoldings: Decimal
    
    init(id: String, currentHoldings: Decimal) {
        self.id = id
        self.currentHoldings = currentHoldings
    }
}
