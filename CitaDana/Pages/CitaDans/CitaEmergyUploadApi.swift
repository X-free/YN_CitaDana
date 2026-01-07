//
//  CitaEmergyUploadApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/10/24.
//

import Foundation

@objcMembers class CitaEmergyUploadApi: LCBaseRequest, LCAPIRequest {
    
    var apiurl = "tsklqb/chick"
    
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
