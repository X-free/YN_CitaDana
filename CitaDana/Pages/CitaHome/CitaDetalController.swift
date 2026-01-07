//
//  CitaDetalController.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/23.
//

import Foundation


@objcMembers class CitaDetalController: CDBaseViewController {
    
    var ctold = ""
    
    init(ctold: String = "") {
        self.ctold = ctold
        super.init(nibName: nil, bundle: nil)
    }
    
    let citaContentView = UIView()
    
    let citaMainView = CitaMainPageView()
    
    var citaListView: CitaDansListView?
    
    var lateral: NSDictionary?
    
    
    var leather: [NSDictionary] = []

    var obviouslyc: String?
    
    var chickurl = ""
    
    @IBOutlet weak var citaNextAcc: UIButton!
    
    
   lazy var leftButton: UIButton = {
        let btn = UIButton()
        btn.titleLabel?.font = .boldSystemFont(ofSize: 16)
        btn.setTitleColor(.black, for: .normal)
        btn.setImage(UIImage(named: "citapopvc"), for: .normal)
       btn.addTarget(self, action: #selector(citaPopController), for: .touchUpInside)
        return btn
    }()
    
    @IBOutlet weak var citaAgreeOp: UIButton!
    
    @IBOutlet weak var citaPravicyBtn: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.leftBarButtonItem = UIBarButtonItem.init(customView: leftButton);
         
        let scrollview = UIScrollView()
        scrollview.showsVerticalScrollIndicator = false
        scrollview.contentInsetAdjustmentBehavior = .never
        view.addSubview(scrollview)
        scrollview.mas_makeConstraints {
            $0?.edges.equalTo()(view)?.insets()(.init(top: 0, left: 0, bottom: CitaDanaTool.citaWindow().safeAreaInsets.bottom + 97, right: 0))
        }
        
        scrollview.addSubview(citaContentView)
        citaContentView.mas_makeConstraints { make in
            make?.edges.equalTo()(scrollview)
            make?.width.equalTo()(scrollview)
        }
        
        citaContentView.addSubview(citaMainView)
        citaMainView.citapopacc.isHidden = true
        citaMainView.mas_makeConstraints { make in
            make?.top.leading().trailing().equalTo()(citaContentView)
        }
        
        if let cview = Bundle.main.loadNibNamed("CitaDansListView", owner: nil, options: nil)?.first as? CitaDansListView {
            citaContentView.addSubview(cview)
            cview.mas_makeConstraints { make in
                make?.top.equalTo()(citaMainView.mas_bottom)?.offset()(12)
                make?.leading.trailing().equalTo()(citaContentView)
                make?.bottom.equalTo()(citaContentView.mas_bottom)
            }
            citaListView = cview
            cview.citaDasBlock = {[weak self] dana in
                                
                let process = dana["process"] as? Int ?? 0
                
                let obviously = dana["obviously"] as? String ?? ""
                
                guard process == 1 else {
                    self?.citaNextObviously()
                    return
                }
                
                if obviously == "window" {
                    
                    let vc = CitaDanaIdViewController()
                    vc.told = self?.ctold ?? ""
                    vc.citaDic = dana as? [String: Any] ?? [:]

                    self?.navigationController?.pushViewController(vc, animated: true)
                 
                } else if obviously == "like" {
                    
                    
                    let vc = CitaCusEmergController()
                    vc.told = self?.ctold ?? ""
                    vc.citaDic = dana as? [String: Any] ?? [:]

                    self?.navigationController?.pushViewController(vc, animated: true)
                 
                } else {
                    
                    let vc = CDCusProgressController()
                    vc.told = self?.ctold ?? ""
                    vc.citaDic = dana as? [String: Any] ?? [:]

                    self?.navigationController?.pushViewController(vc, animated: true)
                 
                    
                }
                 
            }
            
        }
        
        citaAgreeOp.setTitle("I have read and agree", for: .normal)
        citaAgreeOp.setTitleColor(UIColor(red: 119/255.0, green: 119/255.0, blue: 119/255.0, alpha: 1), for: .normal)
        citaAgreeOp.setImage(UIImage(named: "citaopti0"), for: .normal)
        citaAgreeOp.setImage(UIImage(named: "citaopti1"), for: .selected)

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        citaDataLoad()
    }
    
    @objc func citaPopController() {
        navigationController?.popViewController(animated: true)
    }
    
    func citaDataLoad() {
        
        let citaApi = CitaDetailApi()
        citaApi.requestArgument = ["told" : ctold]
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
                  let storm = data["storm"] as? NSDictionary else {
                return
            }
            
            self?.lateral = storm.value(forKey: "lateral") as? NSDictionary ?? NSDictionary()
            
            let operation = self?.lateral?["operation"] as? String ?? ""
            
            self?.leftButton.setTitle(" \(operation)", for: .normal)
            
            if let left = self?.leftButton {
                self?.navigationItem.leftBarButtonItem = UIBarButtonItem.init(customView: left);
            }
            
            self?.citaDetaMainViewData()
            
            self?.leather = storm.value(forKey: "leather") as? [NSDictionary] ?? []
            
            self?.citaListView?.leather = self?.leather ?? []
            
            let lateral = storm.value(forKey: "lateral") as? NSDictionary
            
            self?.citaNextAcc.setTitle(lateral?["social"] as? String ?? "", for: .normal)
            
            if let hollyhocks = storm["hollyhocks"] as? [String: Any],
               let obviously = hollyhocks["obviously"] as? String {
                
                self?.obviouslyc = obviously
                
            } else {
                self?.obviouslyc = ""
            }
            
            if let choo = storm["choo"] as? [String: Any],
                let dee = choo["dee"] as? String,
               let chick = choo["chick"] as? String, chick.isEmpty == false {
                self?.chickurl = chick
                self?.citaAgreeOp.isHidden = false
                self?.citaPravicyBtn.isHidden = false
                
                let attrs = NSMutableAttributedString(string: dee, attributes: [.font: UIFont.systemFont(ofSize: 14), .underlineStyle: NSUnderlineStyle.single, .underlineColor: UIColor(red: 1, green: 124/255.0, blue: 0, alpha: 1), .foregroundColor: UIColor(red: 1, green: 124/255.0, blue: 0, alpha: 1)])
                
                self?.citaPravicyBtn.setAttributedTitle(attrs, for: .normal)
                
            } else {
                self?.citaAgreeOp.isHidden = true
                self?.citaPravicyBtn.isHidden = true
            }
            
        } failure: { request, error in
            
        }

    }
    @IBAction func citaAgreeOptionTap(_ sender: Any) {
        citaAgreeOp.isSelected = !citaAgreeOp.isSelected
    }
    
    @IBAction func citaPrivacyShow(_ sender: Any) {
        let citavc = CitaWebViewController()
        citavc.citaUrl = chickurl
        navigationController?.pushViewController(citavc, animated: true)
    }
    
    @IBAction func citaNext(_ sender: Any) {
        
      
        
        guard obviouslyc?.isEmpty == true else {
            
            citaNextObviously()

            return
        }
        
        if citaAgreeOp.isSelected == false, citaAgreeOp.isHidden == false {

            
            ToastView.share.show(message: "Please read and agree to the loan agreement carefully")

            return
        }
        
        let citaDic = NSMutableDictionary()
        
        let applied = lateral?.value(forKey: "applied") ?? ""
        citaDic.setValue(applied, forKey: "applied")
        let ab = lateral?.value(forKey: "ab") ?? ""
        citaDic.setValue(ab, forKey: "ab")
        let ran = lateral?.value(forKey: "ran") ?? ""
        citaDic.setValue(ran, forKey: "ran")
        let methods = lateral?.value(forKey: "methods") ?? ""
        citaDic.setValue(methods, forKey: "methods")
        
        let citaApi = CitaDanaLoanApi()
        citaApi.requestArgument = citaDic
        let accessory = LCRequestAccessory(showVC: self)
        
        if let accessory = accessory {
            citaApi.add(accessory)
        }
        
        citaApi.start {[weak self] request in
            
            guard let data = citaApi.responseJSONObject as? [String: Any] else {
                return
            }
            
            let feed = data["feed"] as? String ?? ""

                        
            guard let family = data["family"] as? Int, family == 0, let storm =  data["storm"] as? [String: Any], let stakes = storm["stakes"] as? String else {
                
                ToastView.share.show(message: feed)
                return
            }
            

            if let applieds = applied as? String {
                CitaDanaDataUpload.citaDanEvent(oneself: "8", several: "\(self?.several ?? 0)", rock: applieds)

            }
            
            self?.navigationController?.popToRootViewController(animated: false)
            CitaDanaTool.currentTopViewController().tabBarController?.selectedIndex = 0
            
            let citavc = CitaWebViewController()
            citavc.citaUrl = stakes
            CitaDanaTool.currentTopViewController().navigationController?.pushViewController(citavc, animated: true)
            
        } failure: { request, error in
            
        }
        
    }
    
    func citaNextObviously() {
        
        for lea in leather {
            
            let obviouslys = lea["obviously"] as? String ?? ""
            
            if obviouslys == obviouslyc {
                
                if obviouslyc == "window" {
                    
                    let vc = CitaDanaIdViewController()
                    vc.told = ctold
                    
                    vc.citaDic = lea as? [String: Any] ?? [:]
                    
                    navigationController?.pushViewController(vc, animated: true)
                 
                } else if obviouslyc == "like" {
                    
                    let vc = CitaCusEmergController()
                    vc.told = ctold
                    vc.citaDic = lea as? [String: Any] ?? [:]

                    navigationController?.pushViewController(vc, animated: true)
                 
                } else {
                    
                    let vc = CDCusProgressController()
                    vc.told = ctold
                    vc.citaDic = lea as? [String: Any] ?? [:]

                    navigationController?.pushViewController(vc, animated: true)
                    
                }
                
                break
                
            }
        }
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension CitaDetalController {
    
    func citaDetaMainViewData() {
                
        guard let operations = lateral?.value(forKey: "operations") as? NSDictionary else {
            return
        }
        
        let north = operations.value(forKey: "north") as? NSDictionary
        
        
        let engineers = operations.value(forKey: "engineers") as? NSDictionary
        
        
        self.citaMainView.citaTlbl.text = engineers?.value(forKey: "dee") as? String ?? ""
        self.citaMainView.citaTVlbl.text = engineers?.value(forKey: "farm") as? String ?? ""
        
        
        self.citaMainView.citaRlbl.text = north?.value(forKey: "dee") as? String ?? ""
        self.citaMainView.citaRVlbl.text = north?.value(forKey: "farm") as? String ?? ""
        
        self.citaMainView.citaAlbl.text = lateral?.value(forKey: "measured") as? String ?? ""
        self.citaMainView.citaAVlbl.text = lateral?.value(forKey: "ab") as? String ?? ""
     

    }
    
}
