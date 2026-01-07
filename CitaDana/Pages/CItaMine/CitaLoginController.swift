//
//  CitaLoginController.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/19.
//

import Foundation

//ciatloginb
class CitaLoginController: CDBaseViewController {
    
    let ciatloginb: UIImageView = {
        let loginb = UIImageView(image: UIImage(named: "ciatloginb"))
        loginb.isUserInteractionEnabled = true
        return loginb
    }()
    lazy var leftButton: UIButton = {
         let btn = UIButton()
         btn.titleLabel?.font = .boldSystemFont(ofSize: 16)
         btn.setTitleColor(.black, for: .normal)
        
         btn.setImage(UIImage(named: "citapopvc"), for: .normal)
        btn.addTarget(self, action: #selector(citaPopController), for: .touchUpInside)
         return btn
     }()
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.leftBarButtonItem = UIBarButtonItem.init(customView: leftButton);

        view.addSubview(ciatloginb)
        ciatloginb.mas_makeConstraints {
            $0?.top.left().right().equalTo()(view)
            $0?.height.equalTo()(ciatloginb.mas_width)?.multipliedBy()(812.0/375.0)
        }
        
        let safetop = CitaDanaTool.citaWindow().safeAreaInsets.top
        
        if let cview = Bundle.main.loadNibNamed("CitaLoginageView", owner: nil, options: nil)?.first as? CitaLoginageView {
            view.addSubview(cview)
            cview.mas_makeConstraints { make in
//                make?.centerY.equalTo()(view.mas_centerY)?.offset()(35)
                make?.top.mas_equalTo()(safetop + 220)
                make?.left.right().equalTo()(view)?.inset()(12)
                make?.height.equalTo()(cview.mas_width)?.multipliedBy()(398.0/351.0)
            }
            
        }

        
    }
    
    @objc func citaPopController() {
        
        navigationController?.popViewController(animated: true)

    }
    
    
}
