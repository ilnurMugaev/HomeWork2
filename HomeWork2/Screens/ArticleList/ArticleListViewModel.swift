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
            Task { await reload() }
        }
    }
    @Published private(set) var articles: [Article] = []
    @Published private(set) var nextPage: Page? = Page.initial
    @Published private(set) var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    func loadNextPageIfNeeded() async {
        guard !isLoading, let page = nextPage else { return }
        isLoading = true
        defer { isLoading = false }
        
        do {
            let result = try await APIService.shared.fetch(rubric: rubric, page: page)
            articles.append(contentsOf: result.articles)
            nextPage = result.next
        } catch {
            errorMessage = "Не удалось загрузить данные"
        }
    }
    
    func reload() async {
        articles = []
        nextPage = Page.initial
        errorMessage = nil
        await loadNextPageIfNeeded()
    }
}
