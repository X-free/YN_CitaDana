//
//  CitaDanaEventApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/30.
//

import Foundation

class CitaDanaEventApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/sorts"
    }
    
    func requestMethod() -> LCRequestMethod {
        .post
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
