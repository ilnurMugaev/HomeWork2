//
//  ArticleListScreen.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

struct ArticleListScreen: View {
    @StateObject private var viewModel = ArticleListViewModel()
    
    var body: some View {
        List(viewModel.articles) { article in
            ArticleRow(article: article)
                .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .navigationTitle("HomeWork 2")
        .task { await viewModel.load() }
    }
}
