//
//  Login.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

struct LoginMutation: GraphQLEndpoint {
    let mobile: String
    let password: String
    
    var query: String {
        """
        mutation Login($mobile: String!, $password: String!) {
            login(mobile: $mobile, password: $password) {
                accessToken
                user { id name mobile }
            }
        }
        """
    }
    
    var variables: [String: Any]? {
        ["mobile": mobile, "password": password]
    }
    
    var headers: [String: String]? { nil }
}
