//
//  LoginRouter.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

import SwiftUI

@MainActor
struct LoginRouter {
    func view(
        for route: LoginRoute,
        using coordinator: MainCoordinating
    ) -> some View {
        switch route {
        case .singin:
            return CategoriesView()
        case .singup:
            return CategoriesView()
        }
    }
}
