//
//  HomeTableViewCell.swift
//  LabTest_451_469
//
//  Created by Chutikarn R. on 17/11/2567 BE.
//

import UIKit

class ArticleTableViewCell: UITableViewCell {
    @IBOutlet private weak var titleLabel: UILabel!

    static let identifier = "articleCell"

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    /// Configures the cell with a title
    func configCell(title: String) {
        titleLabel.text = title
    }
}
