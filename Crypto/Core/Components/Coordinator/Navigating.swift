//
//  Navigating.swift
//  Crypto
//
//  Created by Rajeshkumar Rajendran on 12/20/26.
//

import Foundation

protocol Navigating {
    func navigate(to route: Coordinator.Route)
    func present(_ sheet: Coordinator.Sheet)
    func dismissSheet()
}
