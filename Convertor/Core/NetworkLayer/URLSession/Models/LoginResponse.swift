//
//  LoginResponse.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

struct LoginResponse: Codable {
    let login: LoginData
    
    struct LoginData: Codable {
        let accessToken: String
        let user: User
    }
}
