//
//  CitaMinePageController.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/19.
//

import Foundation
import SVPullToRefresh

class CitaMinePageController: UIViewController {
    
    let scrollview = UIScrollView()

    let citastack: UIStackView = {
        let citas = UIStackView()
        citas.axis = .vertical
        citas.distribution = .fill
        citas.alignment = .fill
        citas.spacing = 14
        return citas
    }()
    
    var list: [NSDictionary] = []
    
    var mheader: CitaMineHeadView?
    
    var couponsView: CitaCouponsPopView = {
        let view = CitaCouponsPopView(frame: CGRectMake(0, 0, UIScreen.main.bounds.size.width * 0.8,  UIScreen.main.bounds.size.width * 0.8 * 310.0/315.0))
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        scrollview.showsVerticalScrollIndicator = false
        scrollview.contentInsetAdjustmentBehavior = .never
        view.addSubview(scrollview)
        scrollview.mas_makeConstraints {
            $0?.edges.equalTo()(view)?.insets()(.init(top: 0, left: 0, bottom: CitaDanaTool.citaWindow().safeAreaInsets.bottom + 49, right: 0))
        }
        
        scrollview.addSubview(citastack)
        citastack.mas_makeConstraints { make in
            make?.edges.equalTo()(scrollview)
            make?.width.equalTo()(scrollview)
        }
        
        if let cview = Bundle.main.loadNibNamed("CitaMineHeadView", owner: nil, options: nil)?.first as? CitaMineHeadView {
            self.mheader = cview
            citastack.addArrangedSubview(cview)
            
            cview.citaBanner?.isUserInteractionEnabled = true
            
            let bannerTap = UITapGestureRecognizer(target: self, action: #selector(citabannerTap))
            cview.citaBanner?.addGestureRecognizer(bannerTap)
        }
        
        scrollview.addPullToRefresh { [weak self] in
            self?.citaDataLoad()
        }
       
        
        
    }
    
    @objc func citabannerTap() {
        
        let sun = UserDefaults.standard.string(forKey: "sun")

        guard sun == "1" else {
            return
        }
        
        self.couponsView.show()
        
    }
    
    func citaListContent() {
        
        for citav in citastack.arrangedSubviews {
            
            if citav.isKind(of: CitaMineListCell.self) {
                citav.removeFromSuperview()
                citastack.removeArrangedSubview(citav)
            }
           
        }
        
        for item in list {
            
            if let cview = Bundle.main.loadNibNamed("CitaMineListCell", owner: nil, options: nil)?.first as? CitaMineListCell {
                citastack.addArrangedSubview(cview)
                cview.citaView.layer.borderColor = UIColor(red: 255.0/255.0, green: 124.0/255.0, blue: 0.0/255.0, alpha: 1).cgColor
                cview.mas_makeConstraints {
                    $0?.height.mas_equalTo()(64)
                }
                
                cview.stakes = item.value(forKey: "stakes") as? String ?? ""
                
                cview.citaLabel.text = item.value(forKey: "dee") as? String ?? ""
                
                let amazes = item.value(forKey: "amazes") as? String ?? ""
                
                cview.citaIcon.sd_setImage(with: URL(string: amazes))
                
                let tap = UITapGestureRecognizer(target: self, action: #selector(citaListclik(gest: )))
                cview.addGestureRecognizer(tap)
            }
            
        }
        
    }
    
    
    @objc func citaListclik(gest: UIGestureRecognizer) {
        
        guard let view = gest.view as? CitaMineListCell else {
            return
        }
        
        if view.stakes == "cosmo://star.gal.xy/left" {
            
            
            let citavc = CitaSetViewController()
            navigationController?.pushViewController(citavc, animated: true)
            
            return
        }
        
        let citavc = CitaWebViewController()
        citavc.citaUrl = view.stakes
        navigationController?.pushViewController(citavc, animated: true)

    }
    
}

extension CitaMinePageController {
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        citaDataLoad()
    }
    
    func citaDataLoad() {
        
        let citaApi = CitaMineApi()
        
        let accessory = LCRequestAccessory(showVC: self)
        
        if let accessory = accessory {
            citaApi.add(accessory)
        }
        
        citaApi.start {[weak self] request in
            self?.scrollview.pullToRefreshView.stopAnimating()
            guard let data = citaApi.responseJSONObject as? [String: Any] else {
                return
            }
            
//            print("Data: \(data)")
            
            guard let family = data["family"] as? Int, family == 0,
                  let storm = data["storm"] as? NSDictionary,
                    let hoeing = storm["hoeing"] as? [NSDictionary] else {
                return
            }
            
            self?.list = hoeing
            
            self?.citaListContent()
                    
            if let seeds = storm["seeds"] as? [String: Any],
               let famine = seeds["famine"] as? String {
                self?.mheader?.citaLabel?.text = famine
            }
            
        } failure: {[weak self] request, error in
            self?.scrollview.pullToRefreshView.stopAnimating()
        }

    }
    
}
