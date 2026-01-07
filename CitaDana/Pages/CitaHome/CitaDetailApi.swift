//
//  CitaDetailApi.swift
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

import Foundation

class CitaDetailApi: LCBaseRequest, LCAPIRequest {
    
    func apiMethodName() -> String {
        "tsklqb/toil"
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
