//
//  GraphQLParsedError.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

import Foundation

struct GraphQLParsedError: Codable, Error {
    let message: String
    
    var userMessage: String { message }
    
    private enum Keys {
        static let errors = "errors"
        static let message = "message"
    }
    
    static func parse(from data: Data) -> GraphQLParsedError? {
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return nil
        }
        
        if let errors = json[Keys.errors] as? [[String: Any]],
           let first = errors.first,
           let message = first[Keys.message] as? String {
            return GraphQLParsedError(message: message)
        }
        
        if let message = json[Keys.message] as? String {
            return GraphQLParsedError(message: message)
        }
        
        return nil
    }
}
