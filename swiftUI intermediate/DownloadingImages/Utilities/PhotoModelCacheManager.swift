//
//  PhotoModelCacheManager.swift
//  swiftUI intermediate
//
//  Created by Priyanshu Bajpai on 16/07/26.
//

import Foundation
import SwiftUI

class PhotoModelCacheManager {
    static let instance = PhotoModelCacheManager()
    private init() {}
    
    var photocache: NSCache<NSString, UIImage> = {
        var cache = NSCache<NSString, UIImage>()
        cache.countLimit = 100
        cache.totalCostLimit = 100 * 1024 * 1024
        return cache
    }()
    
    func add(key: String, value: UIImage) {
        photocache.setObject(value, forKey: key as NSString)
    }
    
    func get(key: String) -> UIImage? {
        return photocache.object(forKey: key as NSString)
    }
}
