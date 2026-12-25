//
//  PortfolioView.swift
//  Crypto
//

import SwiftUI

struct EditPortfolioView: View {
    @State var editPortfolioViewModel: EditPortfolioViewModel
    @State private var selectedCoin: CoinModel? = nil
    @State private var quantityText: String = ""
    @FocusState private var isFocused: Bool
    private var shouldShowSaveButton: Bool {
        if let selectedCoin,
            editPortfolioViewModel.currentHoldings(for: selectedCoin) != Decimal(string: quantityText) {
            return true
        }
        return false
    }
    
    init(coinDataStore: CoinDataStore, portfolioDataStore: PortfolioDataStore) {
        _editPortfolioViewModel = .init(initialValue: EditPortfolioViewModel(coinDataStore: coinDataStore, portfolioDataStore: portfolioDataStore))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    SearchBarView(searchText: $editPortfolioViewModel.searchText)
                        .focused($isFocused)
                    
                    coinLogoList
                    portfolioInputSection
                }
            }
            .navigationTitle("Edit Portfolio")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    XMarkButton()
                }
                if shouldShowSaveButton {
                    ToolbarItem(placement: .confirmationAction) {
                        saveButton
                    }
                }
            }
            .onChange(of: editPortfolioViewModel.searchText) { _, newValue in
                if newValue.isEmpty {
                    clearSelection()
                }
            }
        }
        .task {
            await editPortfolioViewModel.load()
        }
    }
    
    private var coinLogoList: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 10) {
                if editPortfolioViewModel.searchText.isEmpty {
                    ForEach(editPortfolioViewModel.portfolioCoins) { portfolioCoinModel in
                        coinItemView(for: portfolioCoinModel.coin)
                    }
                } else {
                    ForEach(editPortfolioViewModel.filteredCoins) { coin in
                        coinItemView(for: coin)
                    }
                }
            }
            .padding(.vertical, 4)
            .padding(.leading)
        }
    }
    
    private func coinItemView(for coin: CoinModel) -> some View {
        CoinLogoView(coin: coin)
            .frame(width: 75)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(selectedCoin?.id == coin.id ? Color.theme.themeGreenColor : Color.gray.opacity(0.3), lineWidth: 1)
            )
            .onTapGesture {
                updateSelectdCoin(coin: coin)
            }
    }
    
    private func updateSelectdCoin(coin: CoinModel) {
        withAnimation(.easeIn) {
            selectedCoin = coin
        }
        if let currentHoldings = editPortfolioViewModel.currentHoldings(for: coin) {
            quantityText = currentHoldings.description
        } else {
            quantityText = ""
        }
    }
    
    @ViewBuilder
    private var portfolioInputSection: some View {
        if let selectedCoin {
            VStack(spacing: 20) {
                HStack {
                    Text("Current price of " + selectedCoin.symbol.uppercased())
                    Spacer()
                    Text(selectedCoin.currentPrice, format: .cryptoCurrency(code: Configuration.currencyCode))
                }
                Divider()
                HStack {
                    Text("Amount holding:")
                    Spacer(minLength: 50)
                    TextField("Ex. 1.4", text: $quantityText)
                        .focused($isFocused)
                        .multilineTextAlignment(.trailing)
                        .keyboardType(.decimalPad)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                        )
                }
                Divider()
                HStack {
                    Text("Current value:")
                    Spacer()
                    Text(getCurrentValue(), format: .cryptoCurrency(code: Configuration.currencyCode))
                }
            }
            .animation(.none, value: selectedCoin)
            .padding()
            .font(.headline)
        }
    }
    
    private var saveButton: some View {
        Button("Save") {
            save()
        }
    }
    
    private func getCurrentValue() -> Decimal {
        if let quantity = Decimal(string: quantityText), let selectedCoin {
            return selectedCoin.currentPrice * quantity
        }
        return 0
    }
    
    private func save() {
        guard let selectedCoin, let quantity = Decimal(string: quantityText) else { return }
        isFocused = false
        editPortfolioViewModel.save(selectedCoin, amount: quantity)
        clearSelection()
    }
    
    private func clearSelection() {
        withAnimation(.easeIn) {
            selectedCoin = nil
        }
        editPortfolioViewModel.searchText = ""
        quantityText = ""
    }
}
