//
//  FavoritesViewController.swift
//  Digitron
//
//  Created by Ергазы on 19.12.2026.
//

import UIKit

final class FavoritesViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var emptyStackView: UIStackView!

    // MARK: - Properties

    private let favorites = FavoritesStore.shared

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }

    /// Обновляемся при каждом показе: избранное могли изменить на детали
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        updateEmptyState()
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == ProductDetailViewController.segueIdentifier {
            ProductDetailViewController.prepare(segue, sender: sender)
        }
    }

    // MARK: - State

    private func updateEmptyState() {
        let isEmpty = favorites.products.isEmpty
        tableView.isHidden = isEmpty
        emptyStackView.isHidden = !isEmpty
    }
}

// MARK: - UITableViewDataSource

extension FavoritesViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        favorites.products.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.dequeueProductCell(for: indexPath, product: favorites.products[indexPath.row])
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        guard editingStyle == .delete else { return }
        favorites.remove(at: indexPath.row)
        tableView.deleteRows(at: [indexPath], with: .automatic)
        updateEmptyState()
    }
}

// MARK: - UITableViewDelegate

extension FavoritesViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        performSegue(withIdentifier: ProductDetailViewController.segueIdentifier, sender: favorites.products[indexPath.row])
    }
}
