//
//  SwiftUIView.swift
//  Crypto
//
//  Created by Rajeshkumar Rajendran on 12/19/26.
//

import SwiftUI

struct CoinRowLeftColumn: View {
    let coin: CoinModel
    
    var body: some View {
        HStack(spacing: 0) {
            Text(coin.rank, format: .number)
                .font(.caption)
                .foregroundStyle(Color.theme.secondaryText)
                .frame(minWidth: 30, alignment: .leading)
            CoinImageView(url: coin.image)
                .frame(width: 30, height: 30)
            Text(coin.symbol.uppercased())
                .font(.headline)
                .padding(.leading, 6)
                .foregroundStyle(Color.theme.accent)
        }
    }
}
