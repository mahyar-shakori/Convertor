//
//  GridItemModel.swift
//  Convertor
//
//  Created by Mahyar on 22/09/2025.
//

import Foundation

struct GridItemModel: Identifiable {
    let id = UUID()
    let title: ConvertorTitle
    let colorName: AppColor
    let subtitle: String
}
