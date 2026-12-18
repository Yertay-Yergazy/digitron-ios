//
//  ProductDetailViewController.swift
//  Digitron
//
//  Created by Ергазы on 19.12.2026.
//

import UIKit
import Kingfisher

final class ProductDetailViewController: UIViewController {

    static let segueIdentifier = "showDetail"

    // MARK: - Outlets

    @IBOutlet private weak var heroImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var priceLabel: UILabel!
    @IBOutlet private weak var stockLabel: UILabel!
    @IBOutlet private weak var specsSectionStackView: UIStackView!
    @IBOutlet private weak var specsStackView: UIStackView!
    @IBOutlet private weak var descriptionSectionStackView: UIStackView!
    @IBOutlet private weak var descriptionLabel: UILabel!
    @IBOutlet private weak var favoriteButton: UIButton!

    // MARK: - Properties

    /// Приходит с предыдущего экрана
    var product: Product?
    private let service = ProductService()
    private let favorites = FavoritesStore.shared

    // MARK: - Segue

    /// Общий для каталога и избранного код передачи товара вперёд
    static func prepare(_ segue: UIStoryboardSegue, sender: Any?) {
        guard let detail = segue.destination as? ProductDetailViewController,
              let product = sender as? Product else { return }
        detail.product = product
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let product else { return }
        show(product)
        updateFavoriteButton()
        loadDetails(for: product)
    }

    // MARK: - Actions

    @IBAction private func favoriteTapped(_ sender: UIButton) {
        guard let product else { return }
        favorites.toggle(product)
        updateFavoriteButton()
    }

    // MARK: - Content

    private func show(_ product: Product) {
        heroImageView.kf.setImage(with: product.imageURL)
        nameLabel.text = product.name
        priceLabel.text = product.formattedPrice
        priceLabel.textColor = product.salePrice == nil ? .secondaryLabel : .label
        stockLabel.text = product.availability.title
        stockLabel.textColor = product.availability.color
    }

    private func updateFavoriteButton() {
        guard let product else { return }
        let isFavorite = favorites.contains(product)
        favoriteButton.configuration?.title = isFavorite ? "Убрать из избранного" : "В избранное"
        favoriteButton.configuration?.image = UIImage(systemName: isFavorite ? "heart.fill" : "heart")
    }

    /// В списке характеристик нет, поэтому докачиваем полный товар. Если не вышло, секции остаются скрытыми.
    private func loadDetails(for product: Product) {
        service.fetchProduct(id: product.id) { [weak self] result in
            guard case .success(let full) = result, let details = full.details else { return }
            self?.showDetails(details)
        }
    }

    private func showDetails(_ details: Details) {
        var specs = details.specs
        if let warranty = details.warranty, !warranty.isEmpty {
            specs.append(Spec(name: "Гарантия", value: warranty))
        }
        specs.forEach { specsStackView.addArrangedSubview(makeRow(for: $0)) }
        specsSectionStackView.isHidden = specs.isEmpty

        if let text = details.description, !text.isEmpty {
            descriptionLabel.text = text
            descriptionSectionStackView.isHidden = false
        }
    }

    private func makeRow(for spec: Spec) -> UIStackView {
        let keyLabel = UILabel()
        keyLabel.text = spec.name
        keyLabel.font = .preferredFont(forTextStyle: .subheadline)
        keyLabel.textColor = .secondaryLabel
        keyLabel.numberOfLines = 0
        keyLabel.setContentHuggingPriority(.required, for: .horizontal)

        let valueLabel = UILabel()
        valueLabel.text = spec.value
        valueLabel.font = .preferredFont(forTextStyle: .subheadline)
        valueLabel.textAlignment = .right
        valueLabel.numberOfLines = 0

        let row = UIStackView(arrangedSubviews: [keyLabel, valueLabel])
        row.axis = .horizontal
        row.spacing = 16
        row.alignment = .firstBaseline
        row.isLayoutMarginsRelativeArrangement = true
        row.layoutMargins = UIEdgeInsets(top: 10, left: 0, bottom: 10, right: 0)
        return row
    }
}
