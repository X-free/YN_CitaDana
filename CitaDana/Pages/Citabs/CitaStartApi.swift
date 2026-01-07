//
//  CitaStartApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

import Foundation

@objcMembers class CitaStartApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/hens"
    }
    
    func requestMethod() -> LCRequestMethod {
        .post
    }
    
    func requestSerializerType() -> LCRequestSerializerType {
        .HTTP
    }
    
    func requestTimeoutInterval() -> TimeInterval {
        8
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
