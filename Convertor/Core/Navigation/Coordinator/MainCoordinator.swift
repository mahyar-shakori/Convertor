//
//  MainCoordinator.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

import SwiftUI
import Combine

@MainActor
final class MainCoordinator: ObservableObject, MainCoordinating {
    @Published var path: [NavigationItem] = []
    @Published var currentFlow: AppFlow = .login
    
    private let loginRouter: LoginRouter
    private let mainRouter: MainRouter
    
    var a = true

    init(
        loginRouter: LoginRouter,
        mainRouter: MainRouter
    ) {
        self.loginRouter = loginRouter
        self.mainRouter = mainRouter
    }
    
    @ViewBuilder
    func coordinator(for route: AppRoute) -> some View {
        switch route {
        case .login(let loginRoute):
            loginRouter.view(for: loginRoute, using: self)
        case .main(let mainRoute):
            mainRouter.view(for: mainRoute, using: self)
        }
    }
    
    private func openFeatureScope(for route: AppRoute) {
           switch route {
           case .login:
               DISetup.registerScopedDependencies()
           case .main:
               DISetup.registerScopedDependencies()
           }
       }
   
    func navigate(to route: AppRoute) {
        let item = NavigationItem(route: route)
        path.append(item)
    }
    
    func pop() {
        guard let last = path.popLast() else {
            return
        }

        let container = DIContainer.shared
        container.clear(scope: Scope.route(last.route))
    }
    
    func popToRoot() {
        guard let first = path.first else {
            return
        }
        DIContainer.shared.clearAllScopes()
        openFeatureScope(for: first.route)
        
        path = [first]
    }
    
    func startFlow() {
        let initialRoute: AppRoute
        switch currentFlow {
        case .login:
            initialRoute = .login(.singup)
        case .main:
            initialRoute = .main(.Categories)
        }
        
        openFeatureScope(for: initialRoute)
        path = [NavigationItem(route: initialRoute)]
    }
    
    func switchToMainFlow() {
        DIContainer.shared.clearAllScopes()
        currentFlow = .main
        startFlow()
    }

    func switchToLoginFlow() {
        DIContainer.shared.clearAllScopes()
        currentFlow = .login
        startFlow()
    }
}
