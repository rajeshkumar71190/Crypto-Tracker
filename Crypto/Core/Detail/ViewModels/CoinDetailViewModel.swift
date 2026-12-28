//
//  CoinDetailViewModel.swift
//  Crypto
//
//  Created by Rajeshkumar Rajendran on 12/20/26.
//

import Foundation

@Observable
final class CoinDetailViewModel {
    let coin: CoinModel
    private let coinDetailDataService: any CoinDetailDataServiceProtocol
    private(set) var coinDetail: CoinDetailModel?
    private(set) var overviewStatistics: [StatisticModel] = []
    private var additionalCoinStatistics: [StatisticModel] = []
    private var additionalCoinDetailStatistics: [StatisticModel] = []
    var additionalStatistics: [StatisticModel] {
        additionalCoinStatistics + additionalCoinDetailStatistics
    }
    
    init(coin: CoinModel, coinDetailDataService: any CoinDetailDataServiceProtocol) {
        self.coin = coin
        self.coinDetailDataService = coinDetailDataService
        prepareOverviewStatistics()
        prepareAdditionalCoinStatistics()
    }
    
    func loadCoinDetails() async {
        do {
            self.coinDetail = try await coinDetailDataService.getCoinDetails(for: coin.id)
            self.prepareAdditionalCoinDetailStatistics()
        } catch {
            print(error.localizedDescription)
        }
    }

    private func prepareOverviewStatistics() {
        let priceStat = StatisticModel(title: "Current Price", value: .currency(coin.currentPrice), percentageChange: coin.priceChangePercentage24HDecimal)
        let marketCapStat = StatisticModel(title: "Market Capitalization", value: .currency(coin.marketCap), percentageChange: coin.marketCapChangePercentage24HDecimal)
        let rankStat = StatisticModel(title: "Rank", value: .number(coin.rank), percentageChange: nil)
        let volumeStat = StatisticModel(title: "Volume", value: .currency(coin.totalVolume), percentageChange: nil)
        overviewStatistics = [priceStat, marketCapStat, rankStat, volumeStat]
    }
    
    private func prepareAdditionalCoinStatistics() {
        let highStat = StatisticModel(title: "24h High", value: .currency(coin.high24H ?? 0), percentageChange: nil)
        let lowStat = StatisticModel(title: "24h Low", value: .currency(coin.low24H ?? 0), percentageChange: nil)
        let priceStat = StatisticModel(title: "24h Price Change", value: .currency(coin.priceChange24H ?? 0), percentageChange: coin.priceChangePercentage24HDecimal)
        let marketCapChangeStat = StatisticModel(title: "24h Market Cap Change", value: .currency(coin.marketCapChange24H ?? 0), percentageChange: coin.marketCapChangePercentage24HDecimal)
        additionalCoinStatistics = [highStat, lowStat, priceStat, marketCapChangeStat]
    }
    
    private func prepareAdditionalCoinDetailStatistics() {
        if let coinDetail {
            let blockStat = StatisticModel(title: "Block Time", value: .number(coinDetail.blockTimeInMinutes), percentageChange: nil)
            let hashingStat = StatisticModel(title: "Hashing Algorithm", value: .string(coinDetail.hashingAlgorithm), percentageChange: nil)
            additionalCoinDetailStatistics = [blockStat, hashingStat]
        }
    }
}
