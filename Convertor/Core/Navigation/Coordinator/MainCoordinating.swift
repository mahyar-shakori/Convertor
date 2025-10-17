//
//  MainCoordinating.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

protocol MainCoordinating {
    var path: [NavigationItem] { get set }
    func navigate(to route: AppRoute)
    func pop()
    func popToRoot()
    func startFlow()
    func switchToMainFlow()
    func switchToLoginFlow()
}
