//
//  CoinRowRightColumn.swift
//  Crypto
//

import SwiftUI

struct CoinRowRightColumn: View {
    let coin: CoinModel
    
    var body: some View {
        VStack(alignment: .trailing) {
            Text(coin.currentPrice, format: .cryptoCurrency(code: Configuration.currencyCode))
                .bold()
                .foregroundStyle(Color.theme.accent)
            let priceChangePercentage24H = coin.priceChangePercentage24HDecimal
            let color = priceChangePercentage24H >= 0 ? Color.theme.themeGreenColor : Color.theme.themeRedColor
            Text(priceChangePercentage24H, format: .percent.precision(.fractionLength(2)))
                .foregroundColor(color)
        }
        .containerRelativeFrame(.horizontal, count: 3, spacing: 0, alignment: .trailing)
    }
}
