//
//  HomeView.swift
//  Crypto
//

import SwiftUI
import SwiftData

struct HomeView: View {
    let homeViewModel: HomeViewModel
    let coordinator: Coordinator
    
    init(coordinator: Coordinator, homeViewModel: HomeViewModel) {
        self.coordinator = coordinator
        self.homeViewModel = homeViewModel
    }
    
    var body: some View {
        @Bindable var homeViewModel = homeViewModel
        VStack {
            SearchBarView(searchText: $homeViewModel.searchText)
            columnTitles
            contectView
            Spacer(minLength: 0)
        }
        .task {
            await homeViewModel.loadIfNeeded()
        }
    }
}

extension HomeView {
    @ViewBuilder
    private var columnTitles: some View {
        @Bindable var homeViewModel = homeViewModel
        
        HStack {
            SortColumnTitleView(title: "Coin", sortOption: CoinSortOption.rank,
                                selectedOption: $homeViewModel.coinSortComparator.sortOption, order: $homeViewModel.coinSortComparator.order)
            Spacer()
            SortColumnTitleView(title: "Price", sortOption: CoinSortOption.price,
                                selectedOption: $homeViewModel.coinSortComparator.sortOption, order: $homeViewModel.coinSortComparator.order)
        }
        .font(.caption)
        .foregroundStyle(Color.theme.secondaryText)
        .padding(.horizontal)
    }
    
    @ViewBuilder
    private var contectView: some View {
        switch homeViewModel.loadingState {
        case .idle, .loading:
            ProgressView()
        case .loaded, .refreshing:
            listView
        case .loadingFailed(_):
            ContentUnavailableView {
                Text("Something went wrong.")
            } actions: {
                Button("Retry") {
                    Task { await homeViewModel.loadIfNeeded() }
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }
    
    private var listView: some View {
        @Bindable var coordinator = coordinator
        return List(homeViewModel.filteredCoins) { coin in
            CoinRowView(coin: coin)
                .onTapGesture {
                    coordinator.navigate(to: .coinDetail(coin))
                }
        }
        .listStyle(.plain)
        .refreshable {
            await homeViewModel.reloadCoinDataStore()
        }
        .transition(.move(edge: .leading))
    }
}
