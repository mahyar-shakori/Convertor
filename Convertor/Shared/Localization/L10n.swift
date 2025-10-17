//
//  L10n.swift
//  Convertor
//
//  Created by Mahyar on 09/10/2025.
//

import Foundation

enum L10n {
    enum Categories {
        static var title: String {
            NSLocalizedString("categories.title", comment: "Categories page title")
        }
        static var currency: String {
            NSLocalizedString("categories.currency", comment: "Currency label")
        }
        static var length: String {
            NSLocalizedString("categories.length", comment: "Length label")
        }
        static var weight: String {
            NSLocalizedString("categories.weight", comment: "Weight label")
        }
        static var temperature: String {
            NSLocalizedString("categories.temperature", comment: "Temperature label")
        }
        static var time: String {
            NSLocalizedString("categories.time", comment: "Time label")
        }
    }
    
    enum Network {
        static var invalidURL: String {
            NSLocalizedString("network.invalidURL", comment: "Invalid URL error")
        }
        static var decodingFailed: String {
            NSLocalizedString("network.decodingFailed", comment: "Decoding failed error")
        }
        static var badResponse: String {
            NSLocalizedString("network.badResponse", comment: "Bad response from server")
        }
    }
}
