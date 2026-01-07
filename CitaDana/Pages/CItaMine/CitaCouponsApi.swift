//
//  CitaCouponsApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/10/29.
//

import Foundation

class CitaCouponsApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/introdu"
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
