//
//  FavoritesStore.swift
//  Digitron
//
//  Created by Ергазы on 19.12.2026.
//

import Foundation

/// Хранилище избранного. Класс, а не struct: у него одна общая идентичность,
/// каталог, деталь и вкладка «Избранное» должны видеть одни и те же данные.
final class FavoritesStore {

    static let shared = FavoritesStore()

    private let defaults: UserDefaults
    private let storageKey = "favorites"
    private(set) var products: [Product]

    private init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: storageKey),
           let saved = try? JSONDecoder().decode([Product].self, from: data) {
            products = saved
        } else {
            products = []
        }
    }

    func contains(_ product: Product) -> Bool {
        products.contains { $0.id == product.id }
    }

    func toggle(_ product: Product) {
        if let index = products.firstIndex(where: { $0.id == product.id }) {
            products.remove(at: index)
        } else {
            products.insert(product, at: 0)
        }
        save()
    }

    func remove(at index: Int) {
        products.remove(at: index)
        save()
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(products) else { return }
        defaults.set(data, forKey: storageKey)
    }
}
