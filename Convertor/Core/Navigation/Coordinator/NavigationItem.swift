//
//  NavigationItem.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

import Foundation

struct NavigationItem: Hashable, Identifiable, Equatable {
    let id = UUID()
    let route: AppRoute
}
