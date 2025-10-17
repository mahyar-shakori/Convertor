//
//  GetLoggedUserResponse.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

struct GetLoggedUserResponse: Codable {
    let getLoggedUser: LoggedUserData
    
    struct LoggedUserData: Codable {
        let user: User
    }
}
