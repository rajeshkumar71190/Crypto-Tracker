//
//  HomeStatsView.swift
//  Crypto
//

import SwiftUI

struct StatsView: View {
    let statsViewModel: StatisticsViewModel
    let selectedTab: Coordinator.Tab
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(statsViewModel.statistics) { statistic in
                StatisticView(stat: statistic)
                    .padding(.leading)
                    .containerRelativeFrame(.horizontal, count: 3, spacing: 0, alignment: .leading)
            }
        }
        .containerRelativeFrame(.horizontal, alignment: selectedTab == .portfolio ? .trailing : .leading)
        .animation(.easeInOut, value: selectedTab)
        .task {
            await statsViewModel.loadMarketData()
        }
    }
}
