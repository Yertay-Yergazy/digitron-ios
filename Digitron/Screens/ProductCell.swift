//
//  ProductCell.swift
//  Digitron
//
//  Created by Ергазы on 18.12.2026.
//

import UIKit
import Kingfisher

final class ProductCell: UITableViewCell {

    static let reuseIdentifier = "ProductCell"

    // MARK: - Outlets

    @IBOutlet private weak var productImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var priceLabel: UILabel!
    @IBOutlet private weak var stockLabel: UILabel!

    // MARK: - Reuse

    override func prepareForReuse() {
        super.prepareForReuse()
        // Отменяем загрузку и сбрасываем картинку, иначе при скролле покажется картинка прошлого товара
        productImageView.kf.cancelDownloadTask()
        productImageView.image = nil
    }

    // MARK: - Configure

    func configure(with product: Product) {
        nameLabel.text = product.name
        priceLabel.text = product.formattedPrice
        priceLabel.textColor = product.salePrice == nil ? .secondaryLabel : .label
        stockLabel.text = product.availability.title
        stockLabel.textColor = product.availability.color
        productImageView.kf.setImage(with: product.imageURL)
    }
}

// MARK: - Dequeue

extension UITableView {

    /// Достаёт ячейку товара из пула и заполняет её. Общий код каталога и избранного.
    func dequeueProductCell(for indexPath: IndexPath, product: Product) -> UITableViewCell {
        guard let cell = dequeueReusableCell(withIdentifier: ProductCell.reuseIdentifier, for: indexPath) as? ProductCell else {
            return UITableViewCell()
        }
        cell.configure(with: product)
        return cell
    }
}
