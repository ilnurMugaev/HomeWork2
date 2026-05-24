//
//  ImageCache.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import UIKit

final class ImageCache: @unchecked Sendable {
    static let shared = ImageCache()
    
    private let cache = NSCache<NSURL, UIImage>()
    
    private init() {
        cache.countLimit = 200
        cache.totalCostLimit = 100 * 1024 * 1024
        
        URLCache.shared = URLCache(
            memoryCapacity: 20 * 1024 * 1024,
            diskCapacity: 200 * 1024 * 1024
        )
    }
    
    func image(for url: URL) -> UIImage? {
        cache.object(forKey: url as NSURL)
    }
    
    func insert(_ image: UIImage, for url: URL) {
        cache.setObject(image, forKey: url as NSURL, cost: image.cacheCost)
    }
}

extension UIImage {
    fileprivate var cacheCost: Int {
        guard let cgImage else { return 1024 }
        return cgImage.bytesPerRow * cgImage.height
    }
}
