//
//  CitaDatePopUpView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

import Foundation
import UIKit
import FWPopupViewOC

@objcMembers class CitaDatePopUpView: FWPopupBaseView {
    
    var citaDanaDate: ((String) -> Void)?
    
    let citaPicker = UIDatePicker()
    
    let dateFormate = DateFormatter()

    var value = "" {
        didSet {

            if value.isEmpty == false {
                citaPicker.date = dateFormate.date(from: value) ?? Date()
            }
            
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        dateFormate.dateFormat = "dd-MM-yyyy"

        let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

        backgroundColor = .clear
            
        let citafrontsample = UIImageView(image: UIImage(named: "citacommonbg"))
        addSubview(citafrontsample)
        citafrontsample.mas_makeConstraints {
            $0?.edges.equalTo()(self)
        }
        
        let citaLbl = UILabel()
        citaLbl.text = sun == "2" ? "Mohon konfirmasi" : "Please confirm"
        citaLbl.font = .boldSystemFont(ofSize: 17)
        citaLbl.textColor = .black
        addSubview(citaLbl)
        citaLbl.mas_makeConstraints { make in
            make?.top.mas_equalTo()(16)
            make?.centerX.equalTo()(self)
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
        citapopacc.setTitle(sun == "2" ? "Mengonfirmasi" : "Confirm", for: .normal)
        addSubview(citapopacc)
        citapopacc.mas_makeConstraints { make in
            make?.bottom.mas_equalTo()(-16)
            make?.centerX.equalTo()(self)
        }
        citapopacc.addTarget(self, action: #selector(citapopaccTap), for: .touchUpInside)
        
        citaPicker.datePickerMode = .date
        citaPicker.maximumDate = Date()
        citaPicker.preferredDatePickerStyle = .wheels
        citaPicker.locale = Locale(identifier: "es_MX")
        
        addSubview(citaPicker)
        citaPicker.mas_makeConstraints {
            $0?.top.mas_equalTo()(46)
            $0?.left.mas_equalTo()(15)
            $0?.right.mas_equalTo()(-15)
            $0?.height.mas_equalTo()(260)
        }
        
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
            
            let str = self?.dateFormate.string(from: self?.citaPicker.date ?? Date()) ?? ""
            self?.citaDanaDate?(str)
        }
    }
    
}

