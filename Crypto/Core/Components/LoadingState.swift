//
//  LoadingState.swift
//  Crypto
//

import Foundation

enum LoadingState {
    case idle
    case loading
    case loaded
    case loadingFailed(Error)
    case refreshing
}
