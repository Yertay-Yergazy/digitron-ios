//
//  FilterOptions.swift
//  Digitron
//
//  Created by Ергазы on 19.12.2026.
//

import Foundation

enum SortProduct: CaseIterable {
    case priceAsc
    case priceDesc
    case name

    var title: String {
        switch self {
        case .priceAsc: return "Цена ↑"
        case .priceDesc: return "Цена ↓"
        case .name: return "По названию"
        }
    }
}

/// Настройки, которые уходят на экран фильтра и возвращаются обратно
struct FilterOptions {
    var sort: SortProduct?
    var inStockOnly = false
}
