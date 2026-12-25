//
//  PortfolioDataService.swift
//  Crypto
//

import Foundation
import SwiftData

protocol PortfolioDataServiceProtocol {
    func getPortfolio() throws -> [CoinModelEntity]
    func add(_ coin: CoinModel, amount: Decimal) throws -> [CoinModelEntity]
    func update(_ entity: CoinModelEntity, amount: Decimal) throws -> [CoinModelEntity]
    func delete(_ entity: CoinModelEntity) throws -> [CoinModelEntity]
}

struct PortfolioDataService: PortfolioDataServiceProtocol {
    let context: ModelContext

    func getPortfolio() throws -> [CoinModelEntity] {
        let descriptor = FetchDescriptor<CoinModelEntity>()
        return try context.fetch(descriptor)
    }
    
    func add(_ coin: CoinModel, amount: Decimal) throws -> [CoinModelEntity] {
        let entity = CoinModelEntity(id: coin.id, currentHoldings: amount)
        context.insert(entity)
        try context.save()
        return try getPortfolio()
    }
    
    func update(_ entity: CoinModelEntity, amount: Decimal) throws -> [CoinModelEntity] {
        entity.currentHoldings = amount
        try context.save()
        return try getPortfolio()
    }
    
    func delete(_ entity: CoinModelEntity) throws -> [CoinModelEntity] {
        context.delete(entity)
        try context.save()
        return try getPortfolio()
    }
}
