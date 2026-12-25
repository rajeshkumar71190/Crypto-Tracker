//
//  CoinRowView.swift
//  Crypto
//

import SwiftUI

struct CoinRowView: View {
    let coin: CoinModel
    
    var body: some View {
        HStack(spacing: 0) {
            CoinRowLeftColumn(coin: coin)
            Spacer()
            CoinRowRightColumn(coin: coin)
        }
        .font(.subheadline)
        .contentShape(Rectangle())
    }
}

struct PortfolioCoinRowView: View {
    let portfolioCoinModel: PortfolioCoinModel
    
    var body: some View {
        HStack(spacing: 0) {
            CoinRowLeftColumn(coin: portfolioCoinModel.coin)
            Spacer()
            centerColumn
            CoinRowRightColumn(coin: portfolioCoinModel.coin)
        }
        .font(.subheadline)
        .contentShape(Rectangle())
    }
}


extension PortfolioCoinRowView {
    var centerColumn: some View {
        VStack(alignment: .trailing) {
            Text(portfolioCoinModel.currentHoldingsValue, format: .cryptoCurrency(code: Configuration.currencyCode))
                .bold()
            Text(portfolioCoinModel.currentHoldings, format: .number)
        }
    }
}
