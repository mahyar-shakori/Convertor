//
//  GraphQLRepository.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

final class GraphQLRepository: GraphQLRepositoryProtocol {
    private let api: GraphQLFetching
    
    init(api: GraphQLFetching) {
        self.api = api
    }
    
    func execute<T: Decodable>(_ endpoint: GraphQLEndpoint) async throws -> T {
        try await api.execute(endpoint)
    }
}
