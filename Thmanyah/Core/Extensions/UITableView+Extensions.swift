//
//  UITableView+Extensions.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import Foundation
import UIKit

extension UITableView {
    func dequeueReusableCell<T: UITableViewCell>(ofType type: T.Type, withReuseIdentifier identifier: String? = nil, for indexPath: IndexPath) -> T? {
        let identifier = identifier ?? String(describing: type)
        return dequeueReusableCell(withIdentifier: identifier, for: indexPath) as? T
    }

    func registerCell(type: UITableViewCell.Type) {
        let cellId = String(describing: type)
        register(UINib(nibName: cellId, bundle: nil), forCellReuseIdentifier: cellId)
    }

    func registerCells(_ types: [UITableViewCell.Type]) {
        types.forEach { type in
            let cellId = String(describing: type)
            register(UINib(nibName: cellId, bundle: nil), forCellReuseIdentifier: cellId)
        }
    }
}
