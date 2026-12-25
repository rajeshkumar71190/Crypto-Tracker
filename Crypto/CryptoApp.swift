//
//  CryptoApp.swift
//  Crypto
//

import SwiftUI
import SwiftData


// TODO: Pagination
// TODO: Image caching
@main
struct CryptoApp: App {
    @State private var showLaunchView: Bool = true
    @State var appDependencies = AppDependencies()
    
    init() {
        let appearance = UINavigationBar.appearance()
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor(Color.theme.accent)]
        appearance.titleTextAttributes = [.foregroundColor: UIColor(Color.theme.accent)]
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                NavigationStack {
                    ContentView(appDependencies: appDependencies)
                }
                if showLaunchView {
                    LaunchView(showLaunchView: $showLaunchView)
                        .transition(.opacity)
                }
            }
        }
        .modelContainer(appDependencies.container)
    }
}

