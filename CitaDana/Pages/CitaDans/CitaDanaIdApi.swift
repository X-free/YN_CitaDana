//
//  CitaDetailApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

import Foundation

@objcMembers class CitaDanaIdApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/arduous"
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
