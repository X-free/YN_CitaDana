//
//  CitaDansListView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

import Foundation
import UIKit
import SDWebImage

class CitaDansListView: UIView {
    
    var citaDasBlock: ((NSDictionary) -> Void)?
    
    @IBOutlet weak var clbel: UILabel!
    
    @IBOutlet weak var cstack: UIStackView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        DispatchQueue.main.async { [weak self] in

            let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

            if sun == "2" {
                self?.clbel.text = "Daftar sertifikasi"
            }
            
        }
        
    }
    
    var leather: [NSDictionary] = [] {
        didSet {
            
            for cview in cstack.arrangedSubviews {
                cview.removeFromSuperview()
                cstack.removeArrangedSubview(cview)
            }
            
            for (idx, lea) in leather.enumerated() {
                
                if let cview = Bundle.main.loadNibNamed("CitaDasListItem", owner: nil, options: nil)?.first as? CitaDasListItem {
                    
                    let process = lea["process"] as? Int ?? 0
                    
                    if process == 1 {
                        cview.citasttus?.image = UIImage(named: "citas1")
                        cview.cgresslbl?.text = "\(100 * (idx + 1) / leather.count) %"

                    } else {
                        cview.citasttus?.image = UIImage(named: "citas0")
                        cview.cgresslbl?.text = "0 %"

                    }
                    
                    cview.clbel?.text = lea["dee"] as? String ?? ""
                    
                    let cases = lea["cases"] as? String ?? ""
                    
                    cview.cicon?.sd_setImage(with: URL(string: cases))
                    
                    cstack.addArrangedSubview(cview)
                    cview.mas_makeConstraints { make in
                        make?.height.equalTo()(cview.mas_width)?.multipliedBy()(76/351.0)
                    }
                    
                    if process == 1 {
                        let mul = (CGFloat(idx) + 1.0) / CGFloat(leather.count)
                        
                        cview.gressView.mas_remakeConstraints({ make in
                            make?.left.top().bottom().equalTo()(cview.cgress)
                            make?.width.equalTo()(cview.cgress?.mas_width)?.multipliedBy()(mul)
                        })
                    }
                    
                    if let lea = lea as? [String: Any] {
                        cview.lea = lea
                    }
                    
                    cview.addTarget(self, action: #selector(cviewDanasList(view:)), for: .touchUpInside)
                }
                
            }
            
        }
    }
    
    @objc func cviewDanasList(view: CitaDasListItem) {
        
        if let lea = view.lea as? NSDictionary {
            citaDasBlock?(lea)
        }
        
        
    }
    
}
