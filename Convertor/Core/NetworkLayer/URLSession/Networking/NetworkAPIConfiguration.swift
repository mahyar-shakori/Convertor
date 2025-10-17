//
//  NetworkAPIConfiguration.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

import Foundation

struct NetworkAPIConfiguration {
    let timeoutInterval: TimeInterval
    static let `default` = NetworkAPIConfiguration(timeoutInterval: 30)
}
