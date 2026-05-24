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
        VStack(spacing: 0) {
            Picker("Рубрика", selection: $viewModel.rubric) {
                ForEach(Rubric.allCases) { rubric in
                    Text(rubric.title).tag(rubric)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            
            List(viewModel.articles) { article in
                ArticleRow(article: article)
                    .listRowSeparator(.hidden)
            }
            .listStyle(.plain)
        }
        .navigationTitle("HomeWork 2")
        .task { await viewModel.load() }
    }
}
