//
//  CitaRecodrCellItem.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/22.
//

import Foundation

@objcMembers class CitaRecodrCellItem: UITableViewCell {
    
    @IBOutlet weak var citaIcon: UIImageView!
    
    @IBOutlet weak var citaLabel: UILabel!
    @IBOutlet weak var citaCheck: UIButton!
    
    
    @IBOutlet weak var citaAmout: UILabel!
    
    var privacyUrl = ""
    
    @IBOutlet weak var citaPrivacy: UIButton!
    
    
    @IBOutlet weak var citaStack: UIStackView!
    
    override func awakeFromNib() {
        

    }
    
    
    @IBAction func citaPrivacyClick(_ sender: Any) {
        
        let citavc = CitaWebViewController()
        citavc.citaUrl = privacyUrl
        CitaDanaTool.currentTopViewController().navigationController?.pushViewController(citavc, animated: true)

    }
    
}
