//
//  CitaVozApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/20.
//

import Foundation

class CitaVozApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/refugees"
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
