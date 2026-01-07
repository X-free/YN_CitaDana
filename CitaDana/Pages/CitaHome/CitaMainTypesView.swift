//
//  CitaMainTypesView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/23.
//

import Foundation
import Masonry


@objcMembers class CitaMainTypesView: UIView {
    
    let infos = ["mort", "trivel", "auto"]

    let citastack: UIStackView = {
        let citas = UIStackView()
        citas.axis = .horizontal
        citas.distribution = .fillEqually
        citas.alignment = .fill
        return citas
    }()
    
    let citaIcon: UIImageView = {
        let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

        let icon = UIImageView(image: UIImage(named: "mortm" + sun))
        return icon
    }()
    
    var citaAcc: UIButton?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

        
        let citatype = UILabel()
        citatype.font = .boldSystemFont(ofSize: 15)
        citatype.text = sun == "2" ? "Jenis pinjaman" : "Loan type"
        addSubview(citatype)
        citatype.mas_makeConstraints {
            $0?.left.mas_equalTo()(15)
            $0?.top.mas_equalTo()(15)
        }
        
        addSubview(citastack)
        citastack.mas_makeConstraints {
            $0?.top.equalTo()(citatype.mas_bottom)?.offset()(15)
            $0?.leading.trailing().equalTo()(self)?.inset()(15)
            $0?.height.mas_equalTo()(sun == "1" ? 69 : 86)
        }
        
        for (idx, info) in infos.enumerated() {
            
            let cibt = UIButton(type: .custom)
            cibt.tag = idx
            if sun == "1" {
                cibt.setImage(UIImage(named: info + "n"), for: .normal)
                cibt.setImage(UIImage(named: info + "s"), for: .selected)
            } else {
                
                cibt.setImage(UIImage(named: info + "n" + sun), for: .normal)
                cibt.setImage(UIImage(named: info + "s" + sun), for: .selected)
            }
           
            citastack.addArrangedSubview(cibt)
            cibt.addTarget(self, action: #selector(citaInfoClick(cita: )), for: .touchUpInside)
            if info == "mort" {
                cibt.isSelected = true
                citaAcc = cibt
            }
            
        }
        
        addSubview(citaIcon)
        citaIcon.mas_makeConstraints {
            $0?.top.equalTo()(citastack.mas_bottom)?.offset()(15)
            $0?.leading.trailing().equalTo()(citastack)
            $0?.height.equalTo()(citaIcon.mas_width)?.multipliedBy()(103.0/351.0)
        }
        
        let advance = UILabel()
        advance.font = .boldSystemFont(ofSize: 15)
        advance.text = sun == "2" ? "Perbandingan keuntungan" : "Advantages comparison"
        addSubview(advance)
        advance.mas_makeConstraints {
            $0?.top.equalTo()(citaIcon.mas_bottom)?.offset()(15)
            $0?.leading.trailing().equalTo()(citastack)
        }
        
        let advaceIcon = UIImageView(image: UIImage(named: "advace" + sun))
        addSubview(advaceIcon)
        advaceIcon.mas_makeConstraints {
            $0?.top.equalTo()(advance.mas_bottom)?.offset()(15)
            $0?.leading.trailing().equalTo()(citastack)
            $0?.height.equalTo()(citaIcon.mas_width)?.multipliedBy()(179.0/351.0)
            $0?.bottom.mas_equalTo()(-12)
        }
        
        
    }
    
    @objc func citaInfoClick(cita: UIButton) {
        
        citaAcc?.isSelected = false
        cita.isSelected = true
        citaAcc = cita
        
        let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

        citaIcon.image = UIImage(named: infos[cita.tag] + "m" + sun)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
}
