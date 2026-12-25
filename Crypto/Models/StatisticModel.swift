//
//  StatisticModel.swift
//  Crypto
//

import Foundation

struct StatisticModel: Identifiable {
    enum StatisticValue {
        case currency(Decimal)
        case percentage(Double)
        case number(Int)
        case string(String?)
    }
    var id: String { title }
    let title: String
    let value: StatisticValue
    let percentageChange: Double?
    
    var valueString: String {
        switch value {
        case .currency(let decimal):
            decimal.formatted(.compactCurrency(code: Configuration.currencyCode))
        case .percentage(let double):
            double.formatted(.cryptoPercentage)
        case .number(let int):
            int.formatted(.number)
        case .string(let string):
            string ?? "n/a"
        }
    }
    
}

