//
//  CitaDelViewController.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/23.
//

import Foundation


@objcMembers class CitaDelViewController: CDBaseViewController {
    
    lazy var leftButton: UIButton = {
        let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"
        
         let btn = UIButton()
         btn.titleLabel?.font = .boldSystemFont(ofSize: 16)
         btn.setTitleColor(.black, for: .normal)
        btn.setTitle(sun == "2" ? "Pembatalan akun" : "Account cancellation", for: .normal)
         btn.setImage(UIImage(named: "citapopvc"), for: .normal)
        btn.addTarget(self, action: #selector(citaPopController), for: .touchUpInside)
         return btn
     }()
    
    
    @IBOutlet weak var citaCan: UILabel!
    
    
    @IBOutlet weak var citaHis: UILabel!
    
    
    @IBOutlet weak var citaAllHist: UILabel!
    
    
    
    @IBOutlet weak var citaPeson: UILabel!
    
    
    @IBOutlet weak var citaIncolu: UILabel!
    
    
    @IBOutlet weak var citaPremiss: UILabel!
    
    
    @IBOutlet weak var citaService: UILabel!
    
    
    @IBOutlet weak var citaAllows: UILabel!
    
    @IBOutlet weak var citaAgreeB: UIButton!
    
    @IBOutlet weak var citaOption: UIButton!
    
    
    @IBOutlet weak var citaContinue: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        navigationItem.leftBarButtonItem = UIBarButtonItem.init(customView: leftButton);

        
        let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

        guard sun == "2" else {
            
            return
        }
        
        citaCan.text = "Membatalkan akun Anda akan menyebabkan Anda kehilangan data dan fungsi berikut secara permanen:"
        
        citaHis.text = "• Sejarah:"
        
        citaAllHist.text = "Semua riwayat akan dihapus dan tidak dapat dikembalikan"
        
        citaPeson.text = "• Informasi pribadi:"
        
        citaIncolu.text = "Termasuk informasi identitas Anda, data pribadi, dan informasi terkait lainnya"
        
        citaPremiss.text = "• Prosedur izin aplikasi:"
        
        citaService.text = "Anda tidak akan dapat lagi menggunakan fitur dan layanan produk ini"
        
        citaAllows.text = "Semua pinjaman telah dilunasi."
        
        citaAgreeB.setTitle("Semua pinjaman telah dilunasi.", for: .normal)
        
        citaContinue.setTitle("Setuju dan Lanjutkan", for: .normal)
        
    }
    
    @objc func citaPopController() {
        
        navigationController?.popViewController(animated: true)

    }
    
    @IBAction func citaSelect(_ sender: Any) {
        citaOption.isSelected = !citaOption.isSelected
    }
    
    
    @IBAction func citaDelTap(_ sender: Any) {
        
        guard citaOption.isSelected == true else {
            let sun = UserDefaults.standard.string(forKey: "sun") ?? "1"

            if sun == "2" {
                ToastView.share.show(message: "Harap baca dan setujui konten di atas")

            } else {
                ToastView.share.show(message: "Please read and agree to the above content")

            }
            
            return
        }
        
        let citaApi = CitaDelAccountApi()
        
        let accessory = LCRequestAccessory(showVC: self)
        
        if let accessory = accessory {
            citaApi.add(accessory)
        }
        
        citaApi.start {[weak self] request in
            
            guard let data = citaApi.responseJSONObject as? [String: Any] else {
                return
            }
            
            
            guard let family = data["family"] as? Int, family == 0 else {
                
                if let feed = data["feed"] as? String {
                    
                    ToastView.share.show(message: feed)
                }
                
                return
            }
            
            UserDefaults.standard.set("", forKey: "babel")
            UserDefaults.standard.synchronize()
            
            self?.navigationController?.popToRootViewController(animated: false)
            CitaDanaTool.currentTopViewController().tabBarController?.selectedIndex = 0
            
        } failure: { request, error in
            
        }
    }
}
