//
//  GraphQLEndpoint.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

import Foundation

protocol GraphQLEndpoint: Sendable {
    var query: String { get }
    var variables: [String: Any]? { get }
    var headers: [String: String]? { get }
}

private enum GraphQLKeys {
    static let query = "query"
    static let variables = "variables"
}

extension GraphQLEndpoint {
    var baseURL: String {
        "https://api.reveleat.com/graphql"
    }
    
    func asURLRequest(configuration: NetworkAPIConfiguration) throws -> URLRequest {
        guard let url = URL(string: baseURL) else {
            throw NetworkAPIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = HTTPMethod.post.rawValue
        request.timeoutInterval = configuration.timeoutInterval
        request.setValue(HTTPHeaderValue.json, forHTTPHeaderField: HTTPHeaderKey.contentType)
        
        headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        let body: [String: Any] = [
            GraphQLKeys.query: query,
            GraphQLKeys.variables: variables ?? [:]
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        return request
    }
}
