//
//  CitaHomeApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/18.
//

import Foundation

class CitaHomeApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/storm"
    }
    
    func requestMethod() -> LCRequestMethod {
        .get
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
