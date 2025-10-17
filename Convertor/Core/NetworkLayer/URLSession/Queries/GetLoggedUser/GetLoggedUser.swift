//
//  GetLoggedUserQuery.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

struct GetLoggedUserQuery: GraphQLEndpoint {
    let token: String
    
    var query: String {
        """
        query GetLoggedUser {
            getLoggedUser {
                user { id name mobile }
            }
        }
        """
    }
    
    var variables: [String: Any]? { nil }
    var headers: [String: String]? {
        ["Authorization": "Bearer \(token)"]
    }
}
