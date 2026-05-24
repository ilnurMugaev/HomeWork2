//
//  ArticleListViewModel.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

@MainActor
final class ArticleListViewModel: ObservableObject {
    @Published var rubric: Rubric = .articles {
        didSet {
            guard oldValue != rubric else { return }
            Task { await load() }
        }
    }
    @Published private(set) var articles: [Article] = []
    @Published var errorMessage: String? = nil
    
    func load() async {
        do {
            let result = try await APIService.shared.fetch(rubric: rubric, page: .initial)
            articles = result.articles
        } catch {
            errorMessage = "Не удалось загрузить данные"
        }
    }
}
