//
//  GraphQLService.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

import Foundation

final class GraphQLService: GraphQLFetching {
    private let configuration: NetworkAPIConfiguration
    
    init(configuration: NetworkAPIConfiguration = .default) {
        self.configuration = configuration
    }
    
    func execute<T: Decodable>(_ endpoint: GraphQLEndpoint) async throws -> T {
        let request = try endpoint.asURLRequest(configuration: configuration)
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkAPIError.badResponse
        }
        
        if let parsedError = GraphQLParsedError.parse(from: data) {
            throw NetworkAPIError.graphQLError(parsedError)
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        do {
            let decoded = try decoder.decode(GraphQLWrapper<T>.self, from: data)
            guard let result = decoded.data else {
                throw NetworkAPIError.decodingFailed
            }
            return result
        } catch {
            throw NetworkAPIError.decodingFailed
        }
    }
}
