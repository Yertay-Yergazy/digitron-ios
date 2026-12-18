//
//  CatalogViewController.swift
//  Digitron
//
//  Created by Ергазы on 18.12.2026.
//

import UIKit

final class CatalogViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!

    private let service = ProductService()
    private var products: [Product] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        loadProducts()
    }

    private func loadProducts() {
        service.fetchProducts(page: 1) { [weak self] result in
            switch result {
            case .success(let response):
                self?.products = response.items
                self?.tableView.reloadData()
            case .failure(let error):
                print("Не удалось загрузить товары:", error)
            }
        }
    }
}

extension CatalogViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        products.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProductCell", for: indexPath) as? ProductCell else {
            return UITableViewCell()
        }
        cell.configure(with: products[indexPath.row])
        return cell
    }
}
