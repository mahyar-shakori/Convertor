//
//  NetworkAPIError.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

import Foundation

enum NetworkAPIError: Error, LocalizedError {
    case invalidURL
    case badResponse
    case decodingFailed
    case graphQLError(GraphQLParsedError)

    var errorDescription: String? {
        switch self {
        case .invalidURL: 
            return L10n.Network.invalidURL
        case .badResponse:
            return L10n.Network.badResponse
        case .decodingFailed:
            return L10n.Network.decodingFailed
        case .graphQLError(let parsed):
            return parsed.userMessage
        }
    }
}
