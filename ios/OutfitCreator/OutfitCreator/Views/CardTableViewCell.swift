//
//  CardTableViewCell.swift
//  OutfitCreator
//
//  Created by Antonio Marín Belmonte on 11/11/25.
//

import UIKit

class CardTableViewCell: UITableViewCell {

    
    @IBOutlet weak var ImageItem: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var brandLabel: UILabel!
    @IBOutlet weak var contentViewCell: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        contentViewCell.clipsToBounds = false
        contentViewCell.layer.cornerRadius = 15
        ImageItem.layer.cornerRadius = 15
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
