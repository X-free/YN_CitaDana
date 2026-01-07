//
//  CitaLocationApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

import Foundation

class CitaLocationApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/indicated"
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
