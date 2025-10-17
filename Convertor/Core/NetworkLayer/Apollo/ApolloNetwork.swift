//
//  ApolloNetwork.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

import Apollo
import Foundation

final class ApolloNetwork: @unchecked Sendable {
    static let shared = ApolloNetwork()
    
    private init() {}
    
    lazy var apollo: ApolloClient? = {
        guard let url = URL(string: "https://api.reveleat.com/graphql") else {
            print("❌ Invalid GraphQL URL")
            return nil
        }
        return ApolloClient(url: url)
    }()
}
