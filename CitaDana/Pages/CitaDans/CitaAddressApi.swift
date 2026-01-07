//
//  CitaAddressApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

import Foundation
import UIKit

@objcMembers class CitaAddrTool: NSObject {
    
    @MainActor static let shared = CitaAddrTool()
    
    var citalist: [NSDictionary] = []
    
    func citaGList() {
        
        guard citalist.count == 0 else {
            return
        }
        
        let citaApi = CitaAddressApi()
        
        citaApi.start {[weak self] request in
            
            guard let data = citaApi.responseJSONObject as? [String: Any] else {
                return
            }
            
            
            guard let family = data["family"] as? Int, family == 0,
                  let storm = data["storm"] as? [NSDictionary] else {
                return
            }
           
            print("LLLData: \(storm)")
            
            self?.citalist = storm

            
        } failure: { request, error in
            
        }
    }

    
}

@objcMembers class CitaAddressApi: LCBaseRequest, LCAPIRequest {
    
    var apiurl = "tsklqb/returning"
    
    func apiMethodName() -> String {
        
        apiurl
    }
    
    func requestMethod() -> LCRequestMethod {
        .post
    }
    
    func requestSerializerType() -> LCRequestSerializerType {
        .HTTP
    }
    
    func responseProcess(_ responseObject: Any) -> Any {
        
        if let data = responseObject as? [String: Any] {
            
            return data
        }
        
        return [:]
    }
    
    func ignoreUnifiedResponseProcess() -> Bool {
        true
    }
    
}
