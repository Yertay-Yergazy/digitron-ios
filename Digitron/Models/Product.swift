//
//  Product.swift
//  Digitron
//
//  Created by Ергазы on 18.12.2026.
//

import Foundation

// MARK: - Response

struct ProductsResponse: Codable {
    let items: [Product]
    let total: Int
    let page: Int
    let pageSize: Int
}

// MARK: - Product

struct Product: Codable {
    let id: String
    let name: String
    let brand: String?
    let imageUrl: String?
    let description: String?
    let salePrice: Int?
    let inStock: Bool
    let category: Category
    let offers: [Offer]
    let details: Details?
}

struct Category: Codable {
    let id: String
    let name: String
}

struct Offer: Codable {
    let id: String
    let partNumber: String?
    let fullName: String?
    let quantity: Int
}

struct Details: Codable {
    let gallery: [String]
    let specs: [Spec]
    let description: String?
    let warranty: String?
}

struct Spec: Codable {
    let name: String
    let value: String

    enum CodingKeys: String, CodingKey {
        case name = "n"
        case value = "v"
    }
}


enum Availability {
    case inStock
    case onOrder
}

extension Product {
    var availability: Availability {
        inStock ? .inStock : .onOrder
    }

    var imageURL: URL? {
        imageUrl.flatMap { URL(string: $0) }
    }

    var formattedPrice: String {
        guard let salePrice else { return "Цена по запросу" }
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        let text = formatter.string(from: NSNumber(value: salePrice)) ?? "\(salePrice)"
        return "\(text) ₸"
    }
}
