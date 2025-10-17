//
//  AppRoute.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

enum AppRoute: Hashable {
    case login(LoginRoute)
    case main(MainRoute)
}

enum AppFlow {
    case login
    case main
}

enum LoginRoute: Hashable {
    case singup
    case singin
}

enum MainRoute: Hashable {
    case Categories
}
