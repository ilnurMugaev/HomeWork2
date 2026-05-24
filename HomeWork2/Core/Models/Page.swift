//
//  Page.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import Foundation

struct Page: Hashable {
    let limit: Int
    let offset: Int
    
    static let initial = Page(limit: 15, offset: 0)
}
