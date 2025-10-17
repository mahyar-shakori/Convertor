//
//  MainRouter.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

import SwiftUI

@MainActor
struct MainRouter {
    func view(
        for route: MainRoute,
        using coordinator: MainCoordinating
    ) -> some View {
        switch route {
        case .Categories:
            CategoriesView()
        }
    }
}
