//
//  CitaDanaDataUpload.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

import Foundation


@objcMembers class CitaDanaDataUpload: NSObject {
    
    class func citaDanEvent(oneself: String, several: String, rock: String? = "") {
        
        let citaDic = NSMutableDictionary()
        
        citaDic.setValue(oneself, forKey: "oneself")
        
        citaDic.setValue("2", forKey: "fit")
        
        citaDic.setValue(CitaDataPermiss.citacars(), forKey: "demands")
        citaDic.setValue(CitaDataPermiss.citafarmer(), forKey: "preparation")

        citaDic.setValue(CitaLocationPermiss.sharedManager().instructions, forKey: "instructions")
        citaDic.setValue(CitaLocationPermiss.sharedManager().inevitably, forKey: "inevitably")
        
        
        
        let wrecked = Date().timeIntervalSince1970
        
        if oneself == "8" || oneself == "9" {
            citaDic.setValue(wrecked, forKey: "several")
        } else {
            citaDic.setValue(several, forKey: "several")
        }
        

        citaDic.setValue(wrecked, forKey: "wrecked")

        if let rock = rock, rock.isEmpty == false {
            
            citaDic.setValue(rock, forKey: "rock")

        }
        
        let citaApi = CitaDanaEventApi()
        citaApi.requestArgument = citaDic

        
        
        citaApi.start { request in
            
          
            
        } failure: { request, error in
            
        }
    }
    
    class func preferably() -> String {
        var rpcInfo = utsname()
        uname(&rpcInfo)
        let machine = withUnsafePointer(to: &rpcInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: Int(_SYS_NAMELEN)) {
                String(cString: $0)
            }
        }
        return machine
    }
    
    @MainActor func citaDanaDatass() {
        
        let citaDic = NSMutableDictionary()
        
        citaDic.setValue(CitaDataPermiss.citashoots(), forKey: "shoots")
        
        citaDic.setValue(citaBattery(), forKey: "dig")
        
        var citarich = NSMutableDictionary()
        citarich.setValue(UIDevice.current.systemVersion, forKey: "loam")
        citarich.setValue(UIDevice.current.model, forKey: "friable")
        
        var rpcInfo = utsname()
        uname(&rpcInfo)
        let machine = withUnsafePointer(to: &rpcInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: Int(_SYS_NAMELEN)) {
                String(cString: $0)
            }
        }
        
        citarich.setValue(machine, forKey: "preferably")
        
        citaDic.setValue(citarich, forKey: "rich")
        
        citaDic.setValue(CitaDanaLocTool.disgraced(), forKey: "suitable")
        
        var citainterpret = NSMutableDictionary()
        
        citainterpret.setValue(TimeZone.current.identifier, forKey: "directions")
        citainterpret.setValue(CitaDataPermiss.citacars(), forKey: "peas")
        citainterpret.setValue(Locale.preferredLanguages.first ?? "", forKey: "hens")
        citainterpret.setValue(CitaDanaLocTool.citaNetType(), forKey: "sooner")
        citainterpret.setValue(CitaDataPermiss.citafarmer(), forKey: "humble")
        
        citaDic.setValue(citainterpret, forKey: "interpret")
        
        var results: [String: [String: String]] = [:]
        
        if let dict = CNCopySupportedInterfaces() as? [String] {
            for idict in dict {
                if let info = CNCopyCurrentNetworkInfo(idict as CFString) as NSDictionary?, let map = info as? [String: Any], let mac = map["BSSID"] as? String {
                    results = [
                        "begin": [
                          "reasons": mac, //mac
                          "oversight": map["SSID"] as? String ?? "", //name
                        ]
                    ]
                }
            }
        }

        citaDic.setValue(results, forKey: "results")
        
//        print("XXX: \(citaDic)")

        let citaApi = CitaDanaBaseInfoApi()
        
        do {
                let jsonData = try JSONSerialization.data(withJSONObject: citaDic, options: [])
            
                let jsonString = String(data: jsonData, encoding: .utf8)
                
                
                citaApi.requestArgument = ["storm" : jsonString]

           } catch {
               print("Error converting dictionary to JSON string: \(error.localizedDescription)")
           }
        
        
        citaApi.start {[weak self] request in
            
          
            
        } failure: { request, error in
            
        }

    }
    
    @MainActor func citaBattery() -> [String: String] {
        
        var cita: [String: String] = [:]
        
        let device = UIDevice.current
        let aaronicEnabled = device.isBatteryMonitoringEnabled
        device.isBatteryMonitoringEnabled = true
        defer { device.isBatteryMonitoringEnabled = aaronicEnabled }
        
        let batteryLevel = max(0, min(1.0, device.batteryLevel))
        let rowPercentage = Int(batteryLevel * 100)

        
        cita.updateValue("\(rowPercentage)", forKey: "plough")
        
        if device.batteryState == .charging {
            cita.updateValue("1", forKey: "nitrogen")
        } else {
            cita.updateValue("0", forKey: "nitrogen")
        }
        
        
        return cita
        
    }
    
}
