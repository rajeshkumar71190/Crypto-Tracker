//
//  SettingsView.swift
//  Crypto
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            List {
                coinGeckoSection
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    XMarkButton()
                }
                
            }
        }
    }
    
    private var coinGeckoSection: some View {
        Section {
            VStack(alignment: .leading) {
                Image("coingecko")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                Text("The cryptocurrency data that is used in this app comes from a free API from CoinGecko!.")
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.theme.accent)
            }
            .padding(.vertical)
            Link("Visit CoinGecko", destination: URL(string: "https://www.coingecko.com/en/api")!)
                .tint(.blue)
        } header: {
            Text("CoinGecko")
        }
    }
}

#Preview {
    SettingsView()
}
