//
//  CitaDanaLocTool.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

import Foundation
import SystemConfiguration.CaptiveNetwork
import CoreTelephony


@objcMembers class CitaDanaLocTool: NSObject {
    

   class func disgraced() -> [String: String]  {
        var param = [String: String]()
        var marchers = "0"
        
#if targetEnvironment(simulator)
        marchers = "1"
#else
        marchers = "0"
#endif
        param["secured"] = marchers
        
        var mayhew = "0"
        let arr = [
            "/Applications/Cydia.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/bin/bash",
            "/usr/sbin/sshd",
            "/etc/apt"
        ]
        
        for path in arr {
            if FileManager.default.fileExists(atPath: path) {
                mayhew = "1"
                break
            }
        }
        param["asparagus"] = mayhew
        return param
    }
    
    class func citaNetType() -> String {
        
        var zeroAddress = sockaddr_storage()
        bzero(&zeroAddress, MemoryLayout<sockaddr_storage>.size)
        zeroAddress.ss_len = __uint8_t(MemoryLayout<sockaddr_storage>.size)
        zeroAddress.ss_family = sa_family_t(AF_INET)
        let defaultRouteReachability = withUnsafePointer(to: &zeroAddress) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { address in
                SCNetworkReachabilityCreateWithAddress(nil, address)
            }
        }
        guard let defaultRouteReachability = defaultRouteReachability else {
            return "OTHER"
        }
        var flags = SCNetworkReachabilityFlags()
        let didRetrieveFlags = SCNetworkReachabilityGetFlags(defaultRouteReachability, &flags)
        
        guard didRetrieveFlags == true,
              (flags.contains(.reachable) && !flags.contains(.connectionRequired)) == true
        else {
            return "OTHER"
        }
        if flags.contains(.connectionRequired) {
            return "OTHER"
        } else if flags.contains(.isWWAN) {
            return Self.getDevice5GInfoType()
        } else {
            return "WIFI"
        }
    }
    
    private class func getDevice5GInfoType() -> String {
        let info = CTTelephonyNetworkInfo()
        var status: String
        
        guard let dict = info.serviceCurrentRadioAccessTechnology,
              let firstKey = dict.keys.first,
              let statusTemp = dict[firstKey] else {
            return "OTHER"
        }
        status = statusTemp
        
        if #available(iOS 14.1, *) {
            if status == CTRadioAccessTechnologyNR || status == CTRadioAccessTechnologyNRNSA {
                return "5G"
            }
        }
        
        switch status {
        case CTRadioAccessTechnologyGPRS,
            CTRadioAccessTechnologyEdge,
        CTRadioAccessTechnologyCDMA1x:
            return "2G"
        case CTRadioAccessTechnologyWCDMA,
            CTRadioAccessTechnologyHSDPA,
            CTRadioAccessTechnologyHSUPA,
            CTRadioAccessTechnologyeHRPD,
            CTRadioAccessTechnologyCDMAEVDORev0,
            CTRadioAccessTechnologyCDMAEVDORevA,
        CTRadioAccessTechnologyCDMAEVDORevB:
            return "3G"
        case CTRadioAccessTechnologyLTE:
            return "4G"
        default:
            return "OTHER"
        }
    }
}
