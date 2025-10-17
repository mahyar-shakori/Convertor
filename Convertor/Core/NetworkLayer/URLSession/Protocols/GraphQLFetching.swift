//
//  GraphQLFetching.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

protocol GraphQLFetching: Sendable {
    func execute<T: Decodable>(_ endpoint: GraphQLEndpoint) async throws -> T
}
