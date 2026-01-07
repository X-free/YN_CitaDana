//
//  CitaGuideController.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/19.
//

import Foundation
import Masonry
import FBSDKCoreKit

@objcMembers class CitaGuideController: UIViewController {
    
    var citaHost = ["https://tcdq.dm-quick.com/jkusbyc"]
    
    var citaEnterBloack: (() -> Void)?
    
    var citaScrllView: UIScrollView = {
        let citasc = UIScrollView()
        citasc.isPagingEnabled = true
        citasc.contentInsetAdjustmentBehavior = .never
        return citasc
    }()
    
    var citaGuide = UIImageView(image: UIImage(named: "citadanaspg"))
    
    let citaApi: CitaStartApi = {
        let api = CitaStartApi()
        return api
    }()
    
  
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(citaScrllView)
        citaScrllView.backgroundColor = .red
        citaScrllView.mas_makeConstraints {
            $0?.edges.equalTo()(view)
        }
        citaScrllView.contentSize = CGSize(width: UIScreen.main.bounds.size.width * 2, height: UIScreen.main.bounds.size.height)
    
        citaGuide.contentMode = .scaleAspectFill
        view.addSubview(citaGuide)
        citaGuide.mas_makeConstraints {
            $0?.edges.equalTo()(view)
        }
        
        if UIDevice.current.model.contains("iPad") {
            UserDefaults.standard.set("1", forKey: "sun")
            UserDefaults.standard.synchronize()
            citaEnterBloack?()
            return
        }
        
        CitaDataPermiss.datatPermissRequest()
        
        let accessory = LCRequestAccessory(showVC: self)
        
        if let accessory = accessory {
            citaApi.add(accessory)
        }
        
        let citaDic = NSMutableDictionary()
        
        citaDic.setValue(Locale.preferredLanguages.first ?? "", forKey: "hens")
        citaDic.setValue(isUsingProxy(), forKey: "rigour")
        citaDic.setValue(isUsingVPN(), forKey: "refugees")
        
        citaApi.requestArgument = citaDic
        
        citaDataLoad()
        
    }
    
    func citaDataLoad() {
        
        guard citaHost.count > 0 else {
            CitaDanaHostTool.fetchJSON(from: "https://id3-dc.oss-ap-southeast-5.aliyuncs.com/tunai-cita/tcdp.json") {[weak self] arr, error in
                    
                guard let arr = arr as? [[String: Any]] else {
                    
                    self?.citaDataLoad()
                    
                    return
                }
                
                for host in arr {
                    
                    if let tc = host["tc"] as? String {
                        
                        self?.citaHost.append(tc)
                    }
                    
                }
                
                self?.citaDataLoad()
                
            }
            return
        }
        
        let config = LCNetworkConfig.sharedInstance()
        config.mainBaseUrl = citaHost.first ?? "https://tcdq.dm-quick.com/jkusbyc"
        
        let filter = LCProcessFilter()
        config.processRule = filter
        
//        CProcessFilter *filter = [[LCProcessFilter alloc] init];
//        config.processRule = filter;

        
        
        
        citaHost.remove(at: 0)
        
        citaApi.start {[weak self] request in
            
            guard let data = self?.citaApi.responseJSONObject as? [String: Any] else {
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0, execute: {
                    self?.citaDataLoad()
                })
                
                return
            }
            
            guard let family = data["family"] as? Int, family == 0, let storm = data["storm"] as? NSDictionary else {
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0, execute: {
                    self?.citaDataLoad()
                })
                
                return
            }
            
            if let sun = storm["sun"] as? String {
                
                UserDefaults.standard.set(sun, forKey: "sun")
                
            } else if let sun = storm["sun"] as? Int {
                
                UserDefaults.standard.set("\(sun)", forKey: "sun")

            }
            
            if let toil = storm["toil"] as? String {
                UserDefaults.standard.set(toil, forKey: "toil")

            }
            
            if let arduous = storm.value(forKey: "arduous") as? NSDictionary {
                
                Settings.shared.appID = arduous.value(forKey: "including") as? String ?? ""
                Settings.shared.clientToken = arduous.value(forKey: "meantime") as? String ?? ""
                Settings.shared.displayName = arduous.value(forKey: "soap") as? String ?? ""
                Settings.shared.appURLSchemeSuffix = arduous.value(forKey: "months") as? String ?? ""
                ApplicationDelegate.shared.application(UIApplication.shared, didFinishLaunchingWithOptions: nil)
                
            }
            
            let installed = UserDefaults.standard.bool(forKey: "citainstalled")
            
            if installed == true {
                self?.citaGuide.isHidden = false
                
                self?.citaEnterBloack?()

            } else {
                
                self?.citaGuide.isHidden = true
                
                self?.newFeature()
                
                UserDefaults.standard.set(true, forKey: "citainstalled")
                
                UserDefaults.standard.synchronize()

            }
                 
        } failure: {[weak self] request, error in
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0, execute: {
                self?.citaDataLoad()
            })
            
        }

    }
    
    func nextPageGo(view: UIButton) {
        
        if view.tag == 0 {
            citaScrllView.setContentOffset(CGPoint(x: UIScreen.main.bounds.size.width, y: 0), animated: true)
            
        } else {
            citaEnterBloack?()
        }
        
    }
    
    func isUsingVPN() -> String {
        guard let settings = CFNetworkCopySystemProxySettings()?.takeUnretainedValue() as? [String: Any],
              let scopes = settings["__SCOPED__"] as? [String: Any] else {
            return "0"
        }

        for key in scopes.keys {
            if key.contains("tap") || key.contains("tun") || key.contains("ppp") || key.contains("ipsec") || key.contains("ipsec0") || key.contains("utun") {
                return "1"
            }
        }

        return "0"
    }

    
    func isUsingProxy() -> String {
        if let proxySettings = CFNetworkCopySystemProxySettings()?.takeUnretainedValue() as? [String: Any],
           let httpProxy = proxySettings["HTTPEnable"] as? Int,
           httpProxy == 1 {
            return "1"
        }
        return "0"
    }

    
}


extension CitaGuideController {
    
    
    func newFeature() {
            
            let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"
            
            if let guide = Bundle.main.loadNibNamed("CitaGuidePageView", owner: nil, options: nil)?.first as? CitaGuidePageView {
                
                guide.citaGuidePage?.image = UIImage(named: "citagideO" + sun)
                guide.backgroundColor = .red
                citaScrllView.addSubview(guide)
                guide.mas_makeConstraints {
                    $0?.left.top().equalTo()(citaScrllView)
                    $0?.size.equalTo()(view)
                }
                guide.nextPage?.tag = 0
                guide.nextPage?.addTarget(self, action: #selector(nextPageGo(view:)), for: .touchUpInside)
            }
               
            if let guide = Bundle.main.loadNibNamed("CitaGuidePageView", owner: nil, options: nil)?.first as? CitaGuidePageView {
                guide.citaGuidePage?.image = UIImage(named: "citagideT" + sun)
                citaScrllView.addSubview(guide)
                guide.mas_makeConstraints {
                    $0?.left.mas_equalTo()(UIScreen.main.bounds.size.width)
                    $0?.top.equalTo()(citaScrllView)
                    $0?.size.equalTo()(view)
                }
                guide.nextPage?.tag = 1
                guide.nextPage?.addTarget(self, action: #selector(nextPageGo(view:)), for: .touchUpInside)
            }

        
    }
}


class CitaDanaHostTool: NSObject {
    
    @objc static func fetchJSON(from urlString: String, completion: @escaping ([Any]?, Error?) -> Void) {
        guard let url = URL(string: urlString) else {
            let error = NSError(domain: "InvalidURL",
                                code: 400,
                                userInfo: [NSLocalizedDescriptionKey: "URL error"])
            completion(nil, error)
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(nil, error)
                return
            }
            
            guard let data = data else {
                let error = NSError(domain: "NoData",
                                    code: 404,
                                    userInfo: [NSLocalizedDescriptionKey: "No data received"])
                completion(nil, error)
                return
            }
            
            do {
                if let jsonArray = try JSONSerialization.jsonObject(with: data, options: []) as? [Any] {
                    completion(jsonArray, nil)
                } else {
                    let error = NSError(domain: "InvalidJSON",
                                        code: 500,
                                        userInfo: [NSLocalizedDescriptionKey: "JSON is not an array"])
                    completion(nil, error)
                }
            } catch {
                completion(nil, error)
            }
        }
        task.resume()
    }
    
}
