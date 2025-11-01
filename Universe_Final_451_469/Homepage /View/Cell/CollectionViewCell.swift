//
//  CollectionViewCell.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 4/12/2567 BE.
//

import UIKit

class CollectionViewCell: UICollectionViewCell {
    static let identifier = "CollectionViewCell"
    
    @IBOutlet weak var SpaceImg: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    //@IBOutlet weak var detailsLabel: UILabel!
    @IBOutlet weak var orbitLabel: UILabel!
    //@IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var labelBackgroundView: UIView!
    
    
    func configure(with planet: Planet) {
        labelBackgroundView.layer.cornerRadius = 10
        labelBackgroundView.layer.masksToBounds = true
        
        
        
        
        titleLabel.text = planet.name
        //ตั้งค่าชื่อของดาวเคราะห์ที่จะแสดงใน titleLabel
        orbitLabel.text = "Orbit: \(planet.orbit)"
        // temperatureLabel.text = "Temp: \(planet.temperature)"
        if let url = URL(string: planet.image)//เพื่อดาวน์โหลดภาพจาก URL ของดาวเคราะห์
        {
            URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
                if let error = error {
                    print("Error downloading image: \(error)")
                    return
                }
                
                if let data = data, let image = UIImage(data: data) {
                    DispatchQueue.main.async {//อัปเดต UI บน Main Thread โดยตั้งค่าให้ SpaceImg.image
                        self?.SpaceImg.image = image
                    }
                }
            }.resume()
        }
    }
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
}
