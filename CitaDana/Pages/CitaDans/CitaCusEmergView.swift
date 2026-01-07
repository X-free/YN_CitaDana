//
//  CitaCusEmergView.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

import Foundation
import Contacts
import ContactsUI

class CitaCusEmergSub: UIStackView {
    
    let citaLbl = UILabel()
    
    var citaInputView: CDCusInputView?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        axis = .vertical
        
        distribution = .fill
        
        alignment = .fill
        
        spacing = 12
        
        citaLbl.font = .systemFont(ofSize: 15)
        citaLbl.textColor = .black
        addArrangedSubview(citaLbl)
        
        if let cview = Bundle.main.loadNibNamed("CDCusInputView", owner: nil, options: nil)?.first as? CDCusInputView {
            addArrangedSubview(cview)
            citaInputView = cview
            cview.mas_makeConstraints { make in
                make?.height.mas_equalTo()(42)
            }
            
            cview.citaControl.isHidden = false

            cview.citaRow?.isHidden = false
            
            
        }
        
       
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}


@objcMembers class CitaCusEmergView: UIStackView {
    
    var citaRel = CitaCusEmergSub()
    
    var citaCon = CitaCusEmergSub()
    
    var enumPopup = CitaNumsPopupView(frame: CGRectMake(0, 0, UIScreen.main.bounds.size.width * 0.92, UIScreen.main.bounds.size.width * 0.92 * 368/315.0));

    
    var citaData: NSMutableDictionary = [:] {
        didSet {
            
            citaRel.citaLbl.text = citaData["clearer"] as? String ?? ""
            citaRel.citaInputView?.citaInput?.placeholder = citaData["desirability"] as? String ?? ""
            citaRel.citaInputView?.citaInput?.text = citaData["oversight"] as? String ?? ""

            citaCon.citaLbl.text = citaData["gardeners"] as? String ?? ""
            citaCon.citaInputView?.citaInput?.placeholder = citaData["humility"] as? String ?? ""
            
            if let oversight = citaData["oversight"] as? String,
               let ideas = citaData["ideas"] as? String, ideas.isEmpty == false {
                citaCon.citaInputView?.citaInput?.text = oversight + "|" + ideas
            }
            
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        axis = .vertical
        
        distribution = .fill
        
        alignment = .fill
        
        spacing = 14
        
        citaRel.citaInputView?.backgroundColor = .white
        citaRel.citaInputView?.layer.cornerRadius = 21
        citaRel.citaInputView?.layer.borderWidth = 1
        citaRel.citaInputView?.layer.borderColor = UIColor(red: 255/255.0, green: 210/255.0, blue: 87/255.0, alpha: 1).cgColor
        

        citaCon.citaInputView?.backgroundColor = .white
        citaCon.citaInputView?.layer.cornerRadius = 21
        citaCon.citaInputView?.layer.borderWidth = 1
        citaCon.citaInputView?.layer.borderColor = UIColor(red: 255/255.0, green: 210/255.0, blue: 87/255.0, alpha: 1).cgColor
        
        addArrangedSubview(citaRel)
        
        addArrangedSubview(citaCon)
        
        self.enumPopup.citaDanaNums = { [weak self] dd in
            
            let oversight = dd["oversight"] as? String ?? ""
            
//            self?.citaData.updateValue(oversight, forKey: "oversight")

            if let planting = dd["planting"] as? String {
                self?.citaData.setValue(planting, forKey: "speaking")
            } else if let planting = dd["planting"] as? Int {
                self?.citaData.setValue("\(planting)", forKey: "speaking")
            }
            
            self?.citaRel.citaInputView?.citaInput?.text = oversight

            
        }
        
        citaRel.citaInputView?.block = { [weak self] idx in
            
            if let real = self?.citaData["real"] as? [NSDictionary] {
                self?.enumPopup.citas = real
            }
            
            self?.enumPopup.show()
        }
        
        citaCon.citaInputView?.block = { [weak self] idx in
            self?.meansWright()
        }
        
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension CitaCusEmergView: CNContactPickerDelegate {
    
    private func meansWright() {
        let mainly = CNContactStore.authorizationStatus(for: .contacts)
        switch mainly {
        case .authorized, .limited:
            DispatchQueue.main.async {
                self.meansDisappointment()
            }
        case .notDetermined:
            CNContactStore().requestAccess(for: .contacts) { wright, err in
                if wright {
                    DispatchQueue.main.async {
                        self.meansDisappointment()
                    }
                } else {
                    DispatchQueue.main.async {

                        CitaLocationPermiss.sharedManager().commonPopup.citaDee.text = "Contacts access is off. Please turn it on in Settings to proceed with identity validation."
                        CitaLocationPermiss.sharedManager().commonPopup.show()
                        
                        
                    }

                }
            }
        default:

            DispatchQueue.main.async {

                CitaLocationPermiss.sharedManager().commonPopup.citaDee.text = "Contacts access is off. Please turn it on in Settings to proceed with identity validation."
                CitaLocationPermiss.sharedManager().commonPopup.show()
                
                
            }
            
            
            break
        }

    }
    
    func meansDisappointment() {
        
        let vc = CNContactPickerViewController()
        vc.delegate = self
        CitaDanaTool.currentTopViewController().present(vc, animated: true)
    }
    
    func contactPicker(_ picker: CNContactPickerViewController, didSelect contact: CNContact) {
        let means = contact.givenName + " " + contact.familyName
        var litter = ""
        if let gracey = contact.phoneNumbers.first {
            litter = gracey.value.stringValue
        }
        
        citaData.setValue("\(means)", forKey: "oversight")
        citaData.setValue("\(litter)", forKey: "ideas")

        citaCon.citaInputView?.citaInput?.text = means + "|" + litter

        cita_uploadContact()
        
    }
    
    private func cita_uploadContact() {
        
        DispatchQueue.global().async {
            let ubangiStore = CNContactStore()
            
            let keys = [
                CNContactFamilyNameKey,
                CNContactGivenNameKey,
                CNContactPhoneNumbersKey
            ]
            
            let request = CNContactFetchRequest(keysToFetch: keys as [CNKeyDescriptor])
            
            var array: [[String: Any]] = []
          
            
            do {
                try ubangiStore.enumerateContacts(with: request) { contact, stop in
                    var name = ""
                    if !contact.givenName.isEmpty {
                        name += contact.givenName
                    }
                    if !contact.familyName.isEmpty {
                        if name.isEmpty {
                            name += contact.familyName
                        } else {
                            name += " \(contact.familyName)"
                        }
                    }
                    let overloadedPhones = contact.phoneNumbers.map({ $0.value.stringValue
                    })
                    var dic = [String: Any]()
                    dic["oversight"] = name
                    dic["famine"] = overloadedPhones.joined(separator: ",")
                    
                    
                    array.append(dic)
                }
            } catch {
                
            }


            let citaApi = CitaEmergyUploadApi()
            
            let data = NSMutableDictionary()
            
            do {
                let jsonData = try JSONSerialization.data(withJSONObject: array, options: [])
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    data.setValue(jsonString, forKey: "storm")
                    
                }
            } catch {
                print("Error encoding JSON: \(error)")
            }

            
            citaApi.requestArgument = data
            
            citaApi.start {[weak self] request in
                
                guard let data = citaApi.responseJSONObject as? [String: Any] else {
                    return
                }
                
                
            } failure: { request, error in
                
            }
            
            
        }
    }
    
}
