//
//  CoinChartDetailViewModel.swift
//  Crypto
//

import Foundation
import Observation

@Observable
final class CoinChartDetailViewModel {
    private let coinID: String
    private let coinDetailDataService: any CoinDetailDataServiceProtocol
    private var charts: [ChartRange: CoinChartDetailModel] = [:]
    private var failedRanges: Set<ChartRange> = []
    
    var selectedRange: ChartRange = .day
    var points: [ChartPoint] { charts[selectedRange]?.prices ?? [] }
    var isFailed: Bool { failedRanges.contains(selectedRange) }
    
    init(coinID: String, coinDetailDataService: any CoinDetailDataServiceProtocol) {
        self.coinID = coinID
        self.coinDetailDataService = coinDetailDataService
    }
    
    func loadChartData() async {
        let range = selectedRange
        guard charts[range] == nil else { return }
        failedRanges.remove(range)
        do {
            charts[range] = try await coinDetailDataService.getCoinChartDetails(for: coinID, range: range)
        } catch {
            guard !Task.isCancelled else { return }
            failedRanges.insert(range)
            print(error.localizedDescription)
        }
    }
}
