//
//  FilterViewController.swift
//  Digitron
//
//  Created by Ергазы on 19.12.2026.
//

import UIKit

/// Delegate, через который экран фильтра возвращает выбор на предыдущий экран
protocol FilterViewControllerDelegate: AnyObject {
    func filterViewController(_ controller: FilterViewController, didApply options: FilterOptions)
}

final class FilterViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var sortSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var inStockSwitch: UISwitch!

    // MARK: - Properties

    weak var delegate: FilterViewControllerDelegate?
    /// Текущие настройки приходят с каталога
    var options = FilterOptions()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        sheetPresentationController?.detents = [.medium()]
        sheetPresentationController?.prefersGrabberVisible = true
        setupSortSegments()
        inStockSwitch.isOn = options.inStockOnly
    }

    // MARK: - Setup

    /// Сегменты строим из SortProduct.allCases, чтобы порядок и названия жили в одном месте
    private func setupSortSegments() {
        sortSegmentedControl.removeAllSegments()
        for (index, sort) in SortProduct.allCases.enumerated() {
            sortSegmentedControl.insertSegment(withTitle: sort.title, at: index, animated: false)
        }
        if let sort = options.sort, let index = SortProduct.allCases.firstIndex(of: sort) {
            sortSegmentedControl.selectedSegmentIndex = index
        } else {
            sortSegmentedControl.selectedSegmentIndex = UISegmentedControl.noSegment
        }
    }

    // MARK: - Actions

    @IBAction private func applyTapped(_ sender: UIButton) {
        let index = sortSegmentedControl.selectedSegmentIndex
        let sort = SortProduct.allCases.indices.contains(index) ? SortProduct.allCases[index] : nil
        let result = FilterOptions(sort: sort, inStockOnly: inStockSwitch.isOn)
        delegate?.filterViewController(self, didApply: result)
        dismiss(animated: true)
    }

    @IBAction private func cancelTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
}
