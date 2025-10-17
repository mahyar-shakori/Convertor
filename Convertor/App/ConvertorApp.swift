//
//  ConvertorApp.swift
//  Convertor
//
//  Created by Mahyar on 22/09/2025.
//

import SwiftUI

@main
struct ConvertorApp: App {
    @StateObject private var mainCoordinator: MainCoordinator
    
    init() {
        DISetup.registerAll()
        _mainCoordinator = StateObject(
            wrappedValue: MainCoordinator(
                loginRouter: AppDependencies.loginRouter,
                mainRouter: AppDependencies.mainRouter
            )
        )
    }
    
    var body: some Scene {
        WindowGroup {
            RootView(mainCoordinator: mainCoordinator)
        }
    }
}
