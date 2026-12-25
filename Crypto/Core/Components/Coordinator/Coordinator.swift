//
//  Coordinator.swift
//  Crypto
//

import Observation

@Observable
final class Coordinator: Navigating {
    enum Route: Hashable {
        case coinDetail(_ coin: CoinModel)
    }
    enum Sheet: Identifiable {
        case editPortfolio
        case settings
        var id: Self { self }
    }
    enum Tab: Hashable {
        case livePrices
        case portfolio
    }
    
    var route: Route?
    var sheet: Sheet?
    var tab: Tab = .livePrices

    func navigate(to route: Route) {
        self.route = route
    }
    
    func present(_ sheet: Sheet) {
        self.sheet = sheet
    }
    
    func dismissSheet() {
        self.sheet = nil
    }
}
