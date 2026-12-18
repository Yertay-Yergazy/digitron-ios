//
//  Availability+UI.swift
//  Digitron
//
//  Created by Ергазы on 19.12.2026.
//

import UIKit

/// Подпись и цвет наличия живут в одном месте: их используют и ячейка, и деталь
extension Availability {

    var title: String {
        switch self {
        case .inStock: return "В наличии"
        case .onOrder: return "Под заказ"
        }
    }

    var color: UIColor {
        switch self {
        case .inStock: return .systemGreen
        case .onOrder: return .systemOrange
        }
    }
}
