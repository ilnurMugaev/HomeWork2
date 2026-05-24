//
//  ArticleDetailViewModel.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import Foundation

@MainActor
final class ArticleDetailViewModel: ObservableObject {
    @Published private(set) var items: [Article] = []
    @Published private(set) var isLoading: Bool = false
    private var loaded = false
    
    func loadIfNeeded() async {
        guard !loaded, !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        
        do {
            let result = try await APIService.shared.fetch(
                rubric: .blogs,
                page: Page(limit: 6, offset: 0)
            )
            items = result.articles
            loaded = true
        } catch {
        }
    }
}
