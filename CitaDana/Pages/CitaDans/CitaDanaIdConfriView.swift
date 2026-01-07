//
//  CitaDanaIdConfriView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

import Foundation
import UIKit
import FWPopupViewOC

@objcMembers class CitaDanaIdConfriView: FWPopupBaseView {
    
    var told = ""
    
    var citaDanaConfirm: (() -> Void)?
    
    var citaDatePopView = CitaDatePopUpView(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.size.width * 0.92, height: (UIScreen.main.bounds.size.width * 0.92) * 368.0/315.0))
    
    var citaInput: UITextField?
    
    var pink: [NSMutableDictionary] = [] {
     
        didSet {
            
            for cvie in citastack.arrangedSubviews {
                cvie.removeFromSuperview()
                citastack.removeArrangedSubview(cvie)
            }
            
            for (idx, pin) in pink.enumerated() {
                
                let citaLbl = UILabel()
                citaLbl.text = pin.value(forKey: "feeble") as? String ?? ""
                citaLbl.font = .systemFont(ofSize: 15)
                citaLbl.textColor = .black
                citastack.addArrangedSubview(citaLbl)
                
                if let cview = Bundle.main.loadNibNamed("CDCusInputView", owner: nil, options: nil)?.first as? CDCusInputView {
                    cview.citaInput?.text = pin.value(forKey: "turning") as? String ?? ""
                    cview.index = idx
                    citastack.addArrangedSubview(cview)
                    cview.mas_makeConstraints { make in
                        make?.height.mas_equalTo()(42)
                    }
                    
                    if 2 == idx {
                        
                        citaInput = cview.citaInput
                        

                        cview.block = { [weak self] idx in
                            
                            self?.citaDatePopView.value = self?.citaInput?.text ?? "01-01-2000"
                            
                            self?.citaDatePopView.show()
                        }
                        cview.citaControl.isHidden = false

                        cview.citaRow?.isHidden = false
                    } else {
                        
                        cview.endBlock = { [weak self] idx, vlaue in
                            
                            self?.pink[idx].setValue(vlaue, forKey: "turning")
                            
                        }
                        
                        cview.citaControl.isHidden = true

                        cview.citaRow?.isHidden = true
                    }
                }
                
               
                
            }
            
        }
    }
    
    var melon = ""
    
    let citastack: UIStackView = {
        let citas = UIStackView()
        citas.axis = .vertical
        citas.distribution = .fill
        citas.alignment = .fill
        citas.spacing = 14
        return citas
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        backgroundColor = .clear
        
        let citafrontsample = UIImageView(image: UIImage(named: "citacommonbg"))
        addSubview(citafrontsample)
        citafrontsample.mas_makeConstraints {
            $0?.edges.equalTo()(self)
        }
        
        let citaLbl = UILabel()
        citaLbl.text = "Please confirm"
        citaLbl.font = .boldSystemFont(ofSize: 17)
        citaLbl.textColor = .black
        addSubview(citaLbl)
        citaLbl.mas_makeConstraints { make in
            make?.top.mas_equalTo()(16)
            make?.centerX.equalTo()(self)
        }
        
        let scrollview = UIScrollView()
        scrollview.showsVerticalScrollIndicator = false
        scrollview.contentInsetAdjustmentBehavior = .never
        addSubview(scrollview)
        scrollview.mas_makeConstraints {
            $0?.edges.equalTo()(self)?.insets()(.init(top: 60, left: 14, bottom: 80, right: 14))
        }
        
        scrollview.addSubview(citastack)
        citastack.mas_makeConstraints { make in
            make?.edges.equalTo()(scrollview)
            make?.width.equalTo()(scrollview)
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
        citapopacc.setTitle("Next", for: .normal)
        addSubview(citapopacc)
        citapopacc.mas_makeConstraints { make in
            make?.bottom.mas_equalTo()(-16)
            make?.centerX.equalTo()(self)
        }
        citapopacc.addTarget(self, action: #selector(citapopaccTap), for: .touchUpInside)
        
        
        citaDatePopView.citaDanaDate = { [weak self] date in
            self?.citaInput?.text = date
            self?.pink.last?.setValue(date, forKey: "turning")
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
        
        
        let citaApi = CitaDanaIdConfirApi()
        
        let data = NSMutableDictionary()
        
        data.setValue(told, forKey: "told")
        
        for pin in pink {
            
            let family = pin.value(forKey: "family") as? String ?? ""
            data.setValue(pin.value(forKey: "turning"), forKey: family)

        }
        
        citaApi.requestArgument = data
        
        if let window = UIApplication.shared.keyWindow {
            let accessory = LCRequestAccessory(window: window)
            
            if let accessory = accessory {
                citaApi.add(accessory)
            }
        }
        
        
        citaApi.start {[weak self] request in
            
            guard let data = citaApi.responseJSONObject as? [String: Any] else {
                return
            }
            
//            print("Data: \(data)")
            
            let feed = data["feed"] as? String ?? ""
            
            guard let family = data["family"] as? Int, family == 0 else {
                
                ToastView.share.showWindow(message: feed)
                
                return
            }
            
            self?.hide { [weak self] _ in
                
                self?.citaDanaConfirm?()
            }
          
        } failure: { request, error in
            
        }
        
    }
    
}

