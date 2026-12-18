//
//  ProductService.swift
//  Digitron
//
//  Created by Ергазы on 18.12.2026.
//

import Foundation

enum SortProduct {
    case priceAsc
    case priceDesc
    case name
}

struct ProductService {


    func fetchProducts(
        page: Int,
        inStockOnly: Bool = false,
        sort: SortProduct? = nil,
        completion: @escaping (Result<ProductsResponse, Error>) -> Void
    ) {
        var urlString = "\(API.baseURL)/products?page=\(page)&pageSize=20"
        if inStockOnly { urlString += "&inStock=true" }
        if sort == .priceAsc { urlString += "&sort=price-asc" }
        if sort == .priceDesc { urlString += "&sort=price-desc" }

        load(urlString, completion: completion)
    }

    func fetchProduct(id: String, completion: @escaping (Result<Product, Error>) -> Void) {
        load("\(API.baseURL)/products/\(id)", completion: completion)
    }

    private func load<T: Decodable>(_ urlString: String, completion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: urlString) else {
            completion(.failure(URLError(.badURL)))
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            DispatchQueue.main.async {
                if let error {
                    completion(.failure(error))
                    return
                }
                guard let data else {
                    completion(.failure(URLError(.badServerResponse)))
                    return
                }
                do {
                    completion(.success(try JSONDecoder().decode(T.self, from: data)))
                } catch {
                    completion(.failure(error))
                }
            }
        }.resume()
    }
}
