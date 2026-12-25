//
//  PortfolioView.swift
//  Crypto
//
//  Created by Rajeshkumar Rajendran on 12/21/26.
//

import SwiftUI

struct PortfolioView: View {
    let coordinator: Coordinator
    @State var portfolioViewModel: PortfolioViewModel
    
    init(coordinator: Coordinator, portfolioDataStore: PortfolioDataStore) {
        self.coordinator = coordinator
        _portfolioViewModel = State(initialValue: PortfolioViewModel(portfolioDataStore: portfolioDataStore))
    }
    
    var body: some View {
        VStack {
            SearchBarView(searchText: $portfolioViewModel.searchText)
            columnTitles
            contentView
            Spacer(minLength: 0)
        }
        .task {
            await portfolioViewModel.loadIfNeeded()
        }
    }
    
    private var columnTitles: some View {
        HStack {
            SortColumnTitleView(title: "Coin", sortOption: PortfolioCoinSortOption.rank,
                                selectedOption: $portfolioViewModel.portfolioCoinSortComparator.sortOption,
                                order: $portfolioViewModel.portfolioCoinSortComparator.order)
            Spacer()
            SortColumnTitleView(title: "Holdings", sortOption: PortfolioCoinSortOption.holdings,
                                selectedOption: $portfolioViewModel.portfolioCoinSortComparator.sortOption,
                                order: $portfolioViewModel.portfolioCoinSortComparator.order)
            Spacer()
            SortColumnTitleView(title: "Price", sortOption: PortfolioCoinSortOption.price,
                                selectedOption: $portfolioViewModel.portfolioCoinSortComparator.sortOption,
                                order: $portfolioViewModel.portfolioCoinSortComparator.order)
        }
        .font(.caption)
        .foregroundStyle(Color.theme.secondaryText)
        .padding(.horizontal)
    }
    
    @ViewBuilder
    private var contentView: some View {
        switch portfolioViewModel.loadingState {
        case .idle, .loading:
            ProgressView()
        case .loaded, .refreshing:
            listView
        case .loadingFailed(_):
            ContentUnavailableView {
                Text("Something went wrong.")
            } actions: {
                Button("Retry") {
                    Task { await portfolioViewModel.loadIfNeeded() }
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }
    
    private var listView: some View {
        @Bindable var coordinator = coordinator
        
        return List(portfolioViewModel.filteredCoins) { portfolioCoinModel in
            PortfolioCoinRowView(portfolioCoinModel: portfolioCoinModel)
                .onTapGesture {
                    coordinator.navigate(to: .coinDetail(portfolioCoinModel.coin))
                }
        }
        .listStyle(.plain)
        .refreshable {
            await portfolioViewModel.reloadPortfolioDataStore()
        }
        .transition(.move(edge: .trailing))
    }
}
