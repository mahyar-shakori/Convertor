//
//  CategoriesViewModel.swift
//  Convertor
//
//  Created by Mahyar on 22/09/2025.
//

import Foundation
import Combine

final class CategoriesViewModel: ObservableObject {
    @Published var items = [
        GridItemModel(title: .currency,     colorName: .cyan,   subtitle: L10n.Categories.currency),
        GridItemModel(title: .length,       colorName: .orange, subtitle: L10n.Categories.length),
        GridItemModel(title: .weight,       colorName: .blue,   subtitle: L10n.Categories.weight),
        GridItemModel(title: .temperature,  colorName: .red,    subtitle: L10n.Categories.temperature),
        GridItemModel(title: .time,         colorName: .green,  subtitle: L10n.Categories.time)
    ]
}
