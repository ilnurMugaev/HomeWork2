//
//  ArticleListScreen.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

struct ArticleListScreen: View {
    @EnvironmentObject private var router: Router
    @StateObject private var viewModel = ArticleListViewModel()
    @StateObject private var selection = FlyAwaySelection<Article>()
    
    var body: some View {
        VStack(spacing: 0) {
            rubricPicker
            list
        }
        .background(Color(.systemBackground))
        .navigationTitle("HomeWork 2")
    }
    
    private var rubricPicker: some View {
        Picker("Рубрика", selection: $viewModel.rubric) {
            ForEach(Rubric.allCases) { rubric in
                Text(rubric.title).tag(rubric)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }
    
    private var list: some View {
        List {
            ForEach(viewModel.articles) { article in
                ArticleRow(
                    article: article,
                    flying: selection.isFlying(article),
                    onTap: {
                        selection.select(article) {
                            router.showDetail(article)
                        }
                    },
                    onFlyComplete: { selection.completeAnimation() }
                )
                .listRowSeparator(.hidden)
                .onAppear { triggerPagingIfLast(article) }
            }
            
            if viewModel.nextPage != nil {
                HStack {
                    Spacer()
                    ProgressView().padding(.vertical, 12)
                    Spacer()
                }
                .listRowSeparator(.hidden)
            }
            
            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundStyle(.red)
                    .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
        .task { await viewModel.loadNextPageIfNeeded() }
        .refreshable { await viewModel.reload() }
    }
    
    private func triggerPagingIfLast(_ article: Article) {
        guard article.id == viewModel.articles.last?.id else { return }
        Task { await viewModel.loadNextPageIfNeeded() }
    }
}
