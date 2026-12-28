//
//  Decimal.swift
//  Crypto
//

import Foundation

extension FormatStyle where Self == Decimal.FormatStyle.Currency {
    static func cryptoCurrency(code: String) -> Self {
        .currency(code: code)
        .grouping(.automatic)
        .precision(.fractionLength(2...6))
    }
    
    static func compactCurrency(code: String) -> Self {
        .currency(code: code)
            .notation(.compactName)
            .precision(.fractionLength(0...1))
    }
    
    static func compactPrice(code: String) -> Self {
        .currency(code: code)
            .notation(.compactName)
            .precision(.significantDigits(1...4))
    }
}

extension FormatStyle where Self == FloatingPointFormatStyle<Double>.Percent {
    static var cryptoPercentage: Self {
        .percent
        .precision(.fractionLength(2))
    }
}
