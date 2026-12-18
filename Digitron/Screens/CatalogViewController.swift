//
//  CatalogViewController.swift
//  Digitron
//
//  Created by Ергазы on 18.12.2026.
//

import UIKit

final class CatalogViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var loadingIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var messageStackView: UIStackView!
    @IBOutlet private weak var messageTitleLabel: UILabel!
    @IBOutlet private weak var messageTextLabel: UILabel!
    @IBOutlet private weak var retryButton: UIButton!

    // MARK: - Properties

    private let service = ProductService()
    private var products: [Product] = []
    private var options = FilterOptions()
    private var state: ScreenState = .loading {
        didSet { render() }
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        loadProducts()
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        switch segue.identifier {
        case ProductDetailViewController.segueIdentifier:
            ProductDetailViewController.prepare(segue, sender: sender)
        case "showFilter":
            guard let filter = segue.destination as? FilterViewController else { return }
            filter.options = options   // данные вперёд
            filter.delegate = self     // данные назад придут через delegate
        default:
            break
        }
    }

    // MARK: - Actions

    @IBAction private func retryTapped(_ sender: UIButton) {
        loadProducts()
    }

    // MARK: - Loading

    private func loadProducts() {
        state = .loading
        service.fetchProducts(page: 1, inStockOnly: options.inStockOnly, sort: options.sort) { [weak self] result in
            guard let self else { return }
            switch result {
            case .success(let response):
                self.products = response.items
                // Сортировки по названию на сервере нет, поэтому делаем её здесь
                if self.options.sort == .name {
                    self.products.sort { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
                }
                self.tableView.reloadData()
                self.state = self.products.isEmpty ? .empty : .data
            case .failure:
                self.state = .error("Проверьте подключение к интернету и попробуйте ещё раз")
            }
        }
    }

    // MARK: - State

    private func render() {
        switch state {
        case .loading:
            loadingIndicator.startAnimating()
            tableView.isHidden = true
            messageStackView.isHidden = true
        case .data:
            loadingIndicator.stopAnimating()
            tableView.isHidden = false
            messageStackView.isHidden = true
        case .empty:
            showMessage(title: "Ничего не найдено", text: "Попробуйте изменить фильтр", canRetry: false)
        case .error(let message):
            showMessage(title: "Не удалось загрузить", text: message, canRetry: true)
        }
    }

    /// Общий блок сообщения для пустого списка и ошибки
    private func showMessage(title: String, text: String, canRetry: Bool) {
        loadingIndicator.stopAnimating()
        tableView.isHidden = true
        messageTitleLabel.text = title
        messageTextLabel.text = text
        retryButton.isHidden = !canRetry
        messageStackView.isHidden = false
    }
}

// MARK: - UITableViewDataSource

extension CatalogViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        products.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.dequeueProductCell(for: indexPath, product: products[indexPath.row])
    }
}

// MARK: - UITableViewDelegate

extension CatalogViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        performSegue(withIdentifier: ProductDetailViewController.segueIdentifier, sender: products[indexPath.row])
    }
}

// MARK: - FilterViewControllerDelegate

extension CatalogViewController: FilterViewControllerDelegate {

    func filterViewController(_ controller: FilterViewController, didApply options: FilterOptions) {
        self.options = options
        loadProducts()
    }
}
