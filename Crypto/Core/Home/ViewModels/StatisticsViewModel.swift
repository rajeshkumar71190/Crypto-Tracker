//
//  MarketDataViewModel.swift
//  Crypto
//

import Foundation
import Observation

@Observable
final class StatisticsViewModel {
    private let marketDataService: any MarketDataServiceProtocol
    private let portfolioDataStore: PortfolioDataStore
    private var marketData: MarketDataModel?
    
    init(marketDataService: any MarketDataServiceProtocol, portfolioDataStore: PortfolioDataStore) {
        self.marketDataService = marketDataService
        self.portfolioDataStore = portfolioDataStore
    }
    
    func loadMarketData() async {
        do {
            marketData = try await marketDataService.fetchMarketData()
        } catch NetworkError.apiError(let statusCode, let message) {
            print("Status: \(statusCode)")
            print("Error: \(message)")
        } catch {
            print(error.localizedDescription)
        }
    }
    
    var statistics: [StatisticModel] {
        guard let marketData else { return [] }
        let marketCap = StatisticModel(title: "Market Cap", value: .currency(marketData.marketCap), percentageChange: marketData.marketCapChangePercentage24HUsdDecimal)
        let volume = StatisticModel(title: "24h Volume", value: .currency(marketData.volume), percentageChange: nil)
        let btcDominance = StatisticModel(title: "BTC Dominance", value: .percentage(marketData.btcDominance), percentageChange: nil)
        let (portfolioValue, percentageChange) = calculatePortfolioPercentageChange()
        let portfolio = StatisticModel(title: "Portfolio Value", value: .currency(portfolioValue), percentageChange: percentageChange)
        return [marketCap, volume, btcDominance, portfolio]
    }
    
    private func calculatePortfolioPercentageChange() -> (portfolioValue: Decimal, percentageChange: Double) {
        let portfolioValue = portfolioDataStore.allCoins
            .map { $0.currentHoldingsValue }
            .reduce(Decimal.zero, +)

        let previousValue = portfolioDataStore.allCoins
            .map {
                let percentChange = Decimal($0.coin.priceChangePercentage24HDecimal)
                return $0.currentHoldingsValue / (1 + percentChange)
            }
            .reduce(Decimal.zero, +)

        let currentValueDouble = NSDecimalNumber(decimal: portfolioValue).doubleValue
        let previousValueDouble = NSDecimalNumber(decimal: previousValue).doubleValue

        let percentageChange = previousValueDouble != 0
            ? ((currentValueDouble - previousValueDouble) / previousValueDouble)
            : 0
        return (portfolioValue: portfolioValue, percentageChange: percentageChange)
    }
}
