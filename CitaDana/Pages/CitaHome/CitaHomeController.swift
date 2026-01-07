//
//  CitaHomeController.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/18.
//

import Foundation
import UIKit
import SVPullToRefresh
import Masonry

class CitaHomeController: UIViewController {
    
    let scrollview = UIScrollView()
    
    let citastack: UIStackView = {
        let citas = UIStackView()
        citas.axis = .vertical
        citas.distribution = .fill
        citas.alignment = .fill
        return citas
    }()
    
    let citaMainView = CitaMainPageView()
    
    let citaInfoView = CitaMainTypesView()
    
    var cardListView = TunaiSuperCardListView()
    
    let empview = UIView()

    var citaRun: NSDictionary?
    
    var citaRuns: [NSDictionary] = []

    
    let dateFormate: DateFormatter = {
        let formate = DateFormatter()
        formate.dateFormat = "yyyyMMdd"
        return formate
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
        
        citastack.addArrangedSubview(citaMainView)
        
        citastack.addArrangedSubview(citaInfoView)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(citaMainViewGo))
        citaMainView.addGestureRecognizer(tap)
        
//        NotificationCenter.default.addObserver(forName: Notification.Name(rawValue: "CitaLogin"), object: nil)
        
        let myNotificationName = Notification.Name("CitaLogin")

        
        NotificationCenter.default.addObserver(forName: myNotificationName, object: nil, queue: nil) {[weak self] (notification) in

            DispatchQueue.main.async {
                
                let vc = CitaLoginController()
                
                self?.navigationController?.pushViewController(vc, animated: true)
            }

        }
        
        scrollview.addPullToRefresh { [weak self] in
            self?.citaDataLoad()
        }
        
        cardListView.cardBlock = { [weak self] worked in
            self?.ciataProductGo(worked: worked)
        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        citaDataLoad()
    }
    
    func citaDataLoad() {
        
        let citaApi = CitaHomeApi()
        
        let accessory = LCRequestAccessory(showVC: self)
        
        if let accessory = accessory {
            citaApi.add(accessory)
        }
        
        citaApi.start {[weak self] request in
            
            self?.scrollview.pullToRefreshView.stopAnimating()
            
            guard let data = citaApi.responseJSONObject as? [String: Any] else {
                return
            }
            
            print("Data: \(data)")
            
            guard let family = data["family"] as? Int, family == 0,
                  let storm = data["storm"] as? NSDictionary,
                    let hoeing = storm["hoeing"] as? [NSDictionary] else {
                return
            }
            
            self?.citaRuns = []
            
            for hoe in hoeing {
                
                let planting = hoe["planting"] as? String ?? ""
                
                let running = hoe["running"] as? [NSDictionary] ?? []
                
                if planting == "applied" || planting == "take" {
                    
                    self?.citaRun = running.first
                }
                
                if planting == "Kernin" {
                    self?.citaRuns = running
                }

            }
            
            self?.citaHomeMainViewData()
            
        } failure: {[weak self] request, error in
            self?.scrollview.pullToRefreshView.stopAnimating()
            
            ToastView.share.show(message: "Network Error")

        }

        CitaDataPermiss.datatPermissRequest()

        let upload = CitaDanaDataUpload()
        upload.citaDanaDatass()
        
    }
    
    @objc func citaMainViewGo() {
        
        let worked = String(describing: citaRun?["worked"] ?? 0)
        
        guard worked.isEmpty == false else {
            return
        }

        ciataProductGo(worked: worked)
        
    }
    
    func ciataProductGo(worked: String) {
        let sun = UserDefaults.standard.string(forKey: "sun")
        
        let openingDate = "OpeningDateKey"
        
        let ldates = UserDefaults.standard.string(forKey: openingDate) ?? ""
        
        let cdates = dateFormate.string(from: Date())
        
        if sun == "2",  CitaLocationPermiss.sharedManager().authorizationStatus() == .denied, ldates != cdates {
            
            UserDefaults.standard.set(cdates, forKey: openingDate)
            UserDefaults.standard.synchronize()
            
            CitaLocationPermiss.sharedManager().commonPopup.citaDee.text = "Location is currently disabled. Please enable it in Settings to receive location-based loan recommendations."
            CitaLocationPermiss.sharedManager().commonPopup.show()
            
            
            return
        }
        
        
        guard let babel = UserDefaults.standard.string(forKey: "babel"), babel.isEmpty == false else {
            navigationController?.pushViewController(CitaLoginController(), animated: true)
            return
        }
        
        
        let citaApi = CitaEnterApi()
        citaApi.requestArgument = ["told" : worked]
        let accessory = LCRequestAccessory(showVC: self)
        
        if let accessory = accessory {
            citaApi.add(accessory)
        }
        
        citaApi.start {[weak self] request in
            
            guard let data = citaApi.responseJSONObject as? [String: Any] else {
                return
            }
            
//            print("Data: \(data)")
            
            guard let family = data["family"] as? Int, family == 0,
                  let storm = data["storm"] as? NSDictionary, let stakes = storm["stakes"] as? String else {
                return
            }
            
//            print("XXXX: \(stakes)")
            
            guard stakes.hasPrefix("http") == false else {
                
                let citavc = CitaWebViewController()
                citavc.citaUrl = stakes
                self?.navigationController?.pushViewController(citavc, animated: true)

                return
            }
            
            self?.navigationController?.pushViewController(CitaDetalController(ctold: worked), animated: true)
            
        } failure: { request, error in
            
        }
    }
    
}

extension CitaHomeController {
    
    func citaHomeMainViewData() {
        
        self.citaMainView.citaIcon.sd_setImage(with: URL(string: citaRun?["co"] as? String ?? ""))
        self.citaMainView.citaLabel.text = citaRun?["operation"] as? String ?? ""
        
        self.citaMainView.citaTlbl.text = citaRun?["honour"] as? String ?? ""
        self.citaMainView.citaTVlbl.text = citaRun?["free"] as? String ?? ""
        
        self.citaMainView.citaRlbl.text = citaRun?["trusted"] as? String ?? ""
        self.citaMainView.citaRVlbl.text = citaRun?["compulsion"] as? String ?? ""
        
        self.citaMainView.citaAlbl.text = citaRun?["departure"] as? String ?? ""
        self.citaMainView.citaAVlbl.text = citaRun?["experiment"] as? String ?? ""
     
        self.citaMainView.citapopacc.setTitle(citaRun?["social"] as? String ?? "", for: .normal)
        
        if citaRuns.count > 0 {
            citaInfoView.removeFromSuperview()
            citastack.removeArrangedSubview(citaInfoView)
            
            citastack.addArrangedSubview(cardListView)
            if let citas = citaRuns as? [[String: Any]] {
                cardListView.citas = citas
            }
            
            let fwidth = (UIScreen.main.bounds.size.width - 24) + 15;

            let lines = citaRuns.count
            
            let cardlH = CGFloat(lines) * fwidth * 127/351.0 + 80
            
            cardListView.mas_makeConstraints { make in
                make?.height.mas_equalTo()(cardlH)
            }
            
            let eheigh = UIScreen.main.bounds.size.height - cardlH - UIScreen.main.bounds.size.width/375.0 * 298 - 50
            
            if lines < 2, eheigh > 0 {
                
                empview.backgroundColor = .clear
                citastack.addArrangedSubview(empview)
                empview.mas_makeConstraints { make in
                    make?.height.mas_equalTo()(eheigh)
                }
                
            } else {
                
                empview.removeFromSuperview()
                citastack.removeArrangedSubview(empview)
                
            }
            
        } else {
            
            cardListView.removeFromSuperview()
            citastack.removeArrangedSubview(cardListView)
            
            empview.removeFromSuperview()
            citastack.removeArrangedSubview(empview)
            
            citastack.addArrangedSubview(citaInfoView)
        }
        
    }
    
}
