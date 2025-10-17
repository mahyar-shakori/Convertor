//
//  RootView.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

import SwiftUI

struct RootView: View {
    @ObservedObject private var mainCoordinator : MainCoordinator
    
    init(mainCoordinator: MainCoordinator) {
        self.mainCoordinator = mainCoordinator
    }
    
    var body: some View {
        NavigationStack(path: $mainCoordinator.path) {
            EmptyView()
                .navigationDestination(for: NavigationItem.self) { item in
                    mainCoordinator.coordinator(for: item.route)
                }
        }
        .onAppear {
            if mainCoordinator.path.isEmpty {
                mainCoordinator.startFlow()
            }
        }
        .onChange(of: mainCoordinator.currentFlow) {
            mainCoordinator.startFlow()
        }
    }
}
