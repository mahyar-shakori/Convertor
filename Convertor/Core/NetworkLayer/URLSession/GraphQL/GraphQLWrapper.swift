//
//  GraphQLWrapper.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

struct GraphQLWrapper<T: Decodable>: Decodable {
    let data: T?
}
