//
//  Article.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import Foundation

struct Article: Identifiable, Decodable, Hashable {
    let id: Int
    let title: String
    let url: String
    let imageUrl: String?
    let newsSite: String?
    let summary: String?
    let publishedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id, title, url, summary
        case imageUrl = "image_url"
        case newsSite = "news_site"
        case publishedAt = "published_at"
    }
}
