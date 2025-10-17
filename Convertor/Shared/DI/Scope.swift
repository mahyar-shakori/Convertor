//
//  Scope.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

enum Scope: Hashable {
    case global
    case feature(FeatureType)
    case route(AppRoute)
}

enum FeatureType: Hashable {
    case login
    case main
}
