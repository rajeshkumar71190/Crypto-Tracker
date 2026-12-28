//
//  CoinDetailView.swift
//  Crypto
//

import SwiftUI

struct CoinDetailView: View {
    @State private var coinDetailViewModel: CoinDetailViewModel
    private let coinDetailDataService: any CoinDetailDataServiceProtocol
    private let columns: [GridItem] = [GridItem(.flexible()), GridItem(.flexible())]
    private let spacing: CGFloat = 30
    @State private var expandDescription: Bool = false
    
    init(coin: CoinModel, coinDetailDataService: any CoinDetailDataServiceProtocol) {
        self.coinDetailDataService = coinDetailDataService
        _coinDetailViewModel = .init(initialValue: CoinDetailViewModel(coin: coin, coinDetailDataService: coinDetailDataService))
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack {
                CoinDetailChartView(coinID: coinDetailViewModel.coin.id, coinDetailDataService: coinDetailDataService)
                    .containerRelativeFrame(.vertical) { height, _ in
                        height / 3
                    }
                overviewTitleView
                Divider()
                desciptionView
                overviewGrid
                additionalDetailTitleView
                Divider()
                additionalGrid
                linksSection
            }
            .padding(.horizontal)
        }
        .navigationTitle(coinDetailViewModel.coin.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                HStack {
                    Text(coinDetailViewModel.coin.symbol.uppercased())
                        .font(.headline)
                        .foregroundStyle(Color.theme.secondaryText)
                    CoinImageView(url: coinDetailViewModel.coin.image)
                        .frame(width: 25, height: 25)
                }
            }
            .sharedBackgroundVisibility(.hidden)
        }
        .task {
            await coinDetailViewModel.loadCoinDetails()
        }
    }
    
    private var overviewTitleView: some View {
        Text("Overview")
            .font(.title)
            .bold()
            .foregroundStyle(Color.theme.accent)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    @ViewBuilder
    private var desciptionView: some View {
        if let description = coinDetailViewModel.coinDetail?.description.en {
            VStack(alignment: .leading) {
                Text(description)
                    .lineLimit(expandDescription ? nil : 3)
                    .font(.callout)
                    .foregroundStyle(Color.theme.secondaryText)
                
                Button {
                    withAnimation(.easeInOut) {
                        expandDescription.toggle()
                    }
                } label: {
                    Text(expandDescription ? "Less" : "Read more...")
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(.vertical, 4)
                }
                .tint(.blue)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
    
    private var additionalDetailTitleView: some View {
        Text("Additional Details")
            .font(.title)
            .bold()
            .foregroundStyle(Color.theme.accent)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var overviewGrid: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: spacing) {
            ForEach(coinDetailViewModel.overviewStatistics) { stat in
                StatisticView(stat: stat)
            }
        }
    }
    
    private var additionalGrid: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: spacing) {
            ForEach(coinDetailViewModel.additionalStatistics) { stat in
                StatisticView(stat: stat)
            }
        }
    }
    
    private var linksSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            if let url = coinDetailViewModel.coinDetail?.links.homepage.first {
                Link("Website", destination: url)
            }
            if let url = coinDetailViewModel.coinDetail?.links.subredditUrl {
                Link("Reddit", destination: url)
            }
        }
        .tint(.blue)
        .frame(maxWidth: .infinity, alignment: .leading)
        .font(.headline)
    }
}
