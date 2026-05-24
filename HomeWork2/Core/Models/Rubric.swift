//
//  Rubric.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import Foundation

enum Rubric: String, CaseIterable, Identifiable, Hashable {
    case articles
    case blogs
    case reports
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .articles: return "Новости"
        case .blogs: return "Блоги"
        case .reports: return "Отчёты"
        }
    }
    
    var endpoint: String {
        switch self {
        case .articles: return "articles"
        case .blogs: return "blogs"
        case .reports: return "reports"
        }
    }
}
