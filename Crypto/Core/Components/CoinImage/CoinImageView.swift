//
//  CoinImageView.swift
//  Crypto
//

import SwiftUI

struct CoinImageView: View {
    let url: URL?
    var body: some View {
        AsyncImage(url: url) { phase in
            if let image  = phase.image {
                image
                    .resizable()
                    .scaledToFit()
            } else if phase.error != nil {
                Image(systemName: "photo")
            } else {
                ProgressView()
            }
        }
    }
}

#Preview {
    CoinImageView(url: URL(string: "https://coin-images.coingecko.com/coins/images/12785/large/akash-logo.png?1696512580")!)
}
