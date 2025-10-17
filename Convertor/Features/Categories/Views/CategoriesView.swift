//
//  CategoriesView.swift
//  Convertor
//
//  Created by Mahyar on 22/09/2025.
//

import SwiftUI
import Combine

struct CategoriesView: View {
    @StateObject private var categoriesViewModel: CategoriesViewModel

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    init(categoriesViewModel: CategoriesViewModel = CategoriesViewModel()) {
        _categoriesViewModel = StateObject(wrappedValue: categoriesViewModel)
    }
    
    var body: some View {
        VStack(spacing: 16) {
            headerView
            categoriesGrid
        }
    }
    
    private var headerView: some View {
        Text(L10n.Categories.title)
            .font(.system(size: 28, weight: .bold))
            .padding(.top, 16)
    }
    
    private var categoriesGrid: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(categoriesViewModel.items) { item in
                    categoryCell(for: item)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 32)
        }
    }
    
    private func categoryCell(for item: GridItemModel) -> some View {
        VStack(spacing: 8) {
            categoryTile(for: item)
            categorySubtitle(for: item)
        }
        .padding(.horizontal, 8)
        .padding(.bottom, 32)
    }
    
    private func categoryTile(for item: GridItemModel) -> some View {
        GeometryReader { geo in
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(item.colorName.color)
                
                Text(item.title.rawValue)
                    .font(.system(size: 60, weight: .bold))
            }
            .frame(width: geo.size.width, height: geo.size.width)
        }
        .aspectRatio(1, contentMode: .fit)
    }
    
    private func categorySubtitle(for item: GridItemModel) -> some View {
        Text(item.subtitle)
            .font(.system(size: 16, weight: .medium))
    }
}

#Preview {
    CategoriesView()
}
