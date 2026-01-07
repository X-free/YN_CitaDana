//
//  CitaEmergyNextApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

import Foundation

@objcMembers class CitaEmergyNextApi: LCBaseRequest, LCAPIRequest {
    
    var apiurl = "tsklqb/supply"
    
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
