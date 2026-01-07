//
//  CityEmptyView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

import Foundation

class CityEmptyView: UIView {
    
    @IBOutlet weak var citaRecord: UILabel!
    
    override func awakeFromNib() {
    

        let sun = UserDefaults.standard.string(forKey: "sun")
        
        if sun == "2" {
            
            citaRecord.text = "Tidak ada lagi rekaman."
        }
        
        
    }
    
}
