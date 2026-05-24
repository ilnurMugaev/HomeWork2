//
//  ArticleDetailScreen.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

struct ArticleDetailScreen: View {
    let article: Article
    @EnvironmentObject private var router: Router
    
    @StateObject private var viewModel = ArticleDetailViewModel()
    @StateObject private var selection = FlyAwaySelection<Article>()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                cover
                headerBlock
                Divider().padding(.vertical, 8)
                Text("Похожие материалы")
                    .font(.headline)
                    .padding(.horizontal, 16)
                relatedList
            }
            .padding(.bottom, 32)
        }
        .navigationTitle("Статья")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    router.goHome()
                } label: {
                    Image(systemName: "house")
                }
            }
        }
        .task { await viewModel.loadIfNeeded() }
    }
    
    private var cover: some View {
        CachedAsyncImage(url: URL(string: article.imageUrl ?? "")) { image in
            image.resizable().scaledToFill()
        } placeholder: {
            Color(.systemGray5)
        }
        .frame(height: 220)
        .clipped()
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 16)
    }
    
    private var headerBlock: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(article.title)
                .font(.title3.bold())
            if let site = article.newsSite {
                Text(site)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            if let summary = article.summary {
                Text(summary)
                    .font(.body)
                    .padding(.top, 4)
            }
        }
        .padding(.horizontal, 16)
    }
    
    private var relatedList: some View {
        LazyVStack(spacing: 8) {
            ForEach(viewModel.items) { item in
                ArticleRow(
                    article: item,
                    flying: selection.isFlying(item),
                    onTap: {
                        selection.select(item) {
                            router.showRelated(item)
                        }
                    },
                    onFlyComplete: { selection.completeAnimation() }
                )
                .padding(.horizontal, 16)
            }
            if viewModel.isLoading {
                ProgressView().padding(.vertical, 12)
            }
        }
    }
}
