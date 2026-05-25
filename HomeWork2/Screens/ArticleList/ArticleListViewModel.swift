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

    private var loadingTask: Task<Void, Never>?

    func loadNextPageIfNeeded() async {
        guard !isLoading, let page = nextPage else { return }
        let task = Task { await performFetch(page: page) }
        loadingTask = task
        await task.value
    }

    func reload() async {
        if let loadingTask {
            loadingTask.cancel()
            await loadingTask.value
        }
        articles = []
        nextPage = Page.initial
        errorMessage = nil
        await loadNextPageIfNeeded()
    }

    private func performFetch(page: Page) async {
        let requestedRubric = rubric
        isLoading = true
        defer { isLoading = false }

        do {
            let result = try await APIService.shared.fetch(rubric: requestedRubric, page: page)
            guard !Task.isCancelled, requestedRubric == rubric else { return }
            let existingIds = Set(articles.map(\.id))
            articles.append(contentsOf: result.articles.filter { !existingIds.contains($0.id) })
            nextPage = result.next
        } catch {
            guard !Task.isCancelled, requestedRubric == rubric else { return }
            errorMessage = "Не удалось загрузить данные"
        }
    }
}
