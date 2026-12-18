//
//  ProductCell.swift
//  Digitron
//
//  Created by Ергазы on 18.12.2026.
//

import UIKit
import Kingfisher

final class ProductCell: UITableViewCell {


    @IBOutlet private weak var productImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var priceLabel: UILabel!
    @IBOutlet private weak var stockLabel: UILabel!


    override func prepareForReuse() {
        super.prepareForReuse()
        productImageView.kf.cancelDownloadTask()
        productImageView.image = nil
    }


    func configure(with product: Product) {
        nameLabel.text = product.name
        priceLabel.text = product.formattedPrice
        productImageView.kf.setImage(with: product.imageURL)

        switch product.availability {
        case .inStock:
            stockLabel.text = "В наличии"
            stockLabel.textColor = .systemGreen
        case .onOrder:
            stockLabel.text = "Под заказ"
            stockLabel.textColor = .systemOrange
        }
    }
}
