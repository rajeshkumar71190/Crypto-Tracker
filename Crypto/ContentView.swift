//
//  ContentView.swift
//  Crypto
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var homeViewModel: HomeViewModel
    @State private var portfolioDataStore: PortfolioDataStore
    @State private var coordinator = Coordinator()
    @State private var statisticsViewModel: StatisticsViewModel
    let appDependencies: AppDependencies
    
    var navigationTitle: String {
        switch coordinator.tab {
        case .livePrices:
            "Live Prices"
        case .portfolio:
            "Portfolio"
        }
    }
    
    init(appDependencies: AppDependencies) {
        self.appDependencies = appDependencies
        
        let coinDataStore = CoinDataStore(coinDataService: appDependencies.coinDataService)
        let portfolioDataStore = PortfolioDataStore(coinDataService: appDependencies.coinDataService,
                                                    portfolioDataService: appDependencies.portfolioDataService)
        _portfolioDataStore = .init(initialValue: portfolioDataStore)
        _homeViewModel = .init(initialValue: HomeViewModel(coinDataStore: coinDataStore))
        _statisticsViewModel = .init(initialValue: StatisticsViewModel(marketDataService: appDependencies.marketDataService,
                                                                       portfolioDataStore: portfolioDataStore))
    }
    
    var body: some View {
        VStack {
            StatsView(statsViewModel: statisticsViewModel, selectedTab: coordinator.tab)
            
            TabView(selection: $coordinator.tab) {
                Tab("Live Prices", systemImage: "chart.xyaxis.line", value: Coordinator.Tab.livePrices) {
                    HomeView(coordinator: coordinator, homeViewModel: homeViewModel)
                }
                
                Tab("Portfolio", systemImage: "briefcase", value: Coordinator.Tab.portfolio) {
                    PortfolioView(coordinator: coordinator, portfolioDataStore: portfolioDataStore)
                }
            }
            .navigationTitle(navigationTitle)
            .toolbar {
                navigationButtons
            }
        }
        .sheet(item: $coordinator.sheet) { sheet in
            switch sheet {
            case .settings:
                SettingsView()
            case .editPortfolio:
                EditPortfolioView(coinDataStore: homeViewModel.coinDataStore, portfolioDataStore: portfolioDataStore)
            }
        }
        .navigationDestination(item: $coordinator.route) { route in
            if case .coinDetail(let coin) = route {
                CoinDetailView(coin: coin, coinDetailDataService: appDependencies.coinDetailDataService)
            }
        }
    }
    
    @ViewBuilder
    private var navigationButtons: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Button {
                coordinator.present(.settings)
            } label: {
                Image(systemName: "info")
            }

        }
        if coordinator.tab == .portfolio {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    coordinator.present(.editPortfolio)
                } label: {
                    Image(systemName: "plus")
                }

            }
        }
    }
}
