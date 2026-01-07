//
//  CitaDanaIdGuideView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

import Foundation
import UIKit
import FWPopupViewOC

@objcMembers class CitaDanaIdGuideView: FWPopupBaseView {
    
    var citaDanaGuide: (() -> Void)?
    
    let citafrontsample = UIImageView(image: UIImage(named: "citafrontsample"))

    let citaIcon = UIImageView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        backgroundColor = .clear
        
        let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

        if sun == "2" {
            citafrontsample.image = UIImage(named: "citafrontsample2")
        }
        
        addSubview(citafrontsample)
        citafrontsample.mas_makeConstraints {
            $0?.edges.equalTo()(self)
        }
        
        let citaLbl = UILabel()
        citaLbl.text = sun == "2" ? "Demonstrasi" : "Demonstration"
        citaLbl.font = .boldSystemFont(ofSize: 17)
        citaLbl.textColor = .black
        addSubview(citaLbl)
        citaLbl.mas_makeConstraints { make in
            make?.top.mas_equalTo()(16)
            make?.centerX.equalTo()(self)
        }
        
        citaIcon.image = UIImage(named: sun == "2" ? "citafront2" :  "citafront")
        citaIcon.contentMode = .scaleAspectFit
        citaIcon.clipsToBounds = true
        addSubview(citaIcon)
        citaIcon.mas_makeConstraints {
            $0?.top.equalTo()(citaLbl.mas_bottom)?.offset()(12)
            $0?.centerX.equalTo()(self)
            $0?.size.mas_equalTo()(CGSize(width: 311.0 * (UIScreen.main.bounds.size.width - 50)/414.0, height: 172.0 * (UIScreen.main.bounds.size.width - 50)/414.0))
        }
        
        let citaclose = UIButton()
        citaclose.setImage(UIImage(named: "citapopclse"), for: .normal)
        addSubview(citaclose)
        citaclose.mas_makeConstraints {
            $0?.top.mas_equalTo()(16)
            $0?.trailing.mas_equalTo()(-16)
        }
        citaclose.addTarget(self, action: #selector(citacloseTap), for: .touchUpInside)
        
        let citapopacc = UIButton()
        citapopacc.setBackgroundImage(UIImage(named: "citapopacc"), for: .normal)
        citapopacc.setTitleColor(.white, for: .normal)
        citapopacc.titleLabel?.font = .boldSystemFont(ofSize: 16)
        citapopacc.setTitle(sun == "2" ? "Berikutnya" : "Next", for: .normal)
        addSubview(citapopacc)
        citapopacc.mas_makeConstraints { make in
            make?.bottom.mas_equalTo()(-16)
            make?.centerX.equalTo()(self)
        }
        citapopacc.addTarget(self, action: #selector(citapopaccTap), for: .touchUpInside)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configProperty() {
        
        let property = FWPopupBaseViewProperty.manager()
        property?.popupAlignment = .center
        property?.popupAnimationStyle = .scale
        property?.touchWildToHide = "0"
        vProperty = property
        
        
    }
    
    @objc func citacloseTap() {
        hide()
    }
    
    @objc func citapopaccTap() {
        hide {[weak self] _ in
            self?.citaDanaGuide?()
        }
    }
    
}
