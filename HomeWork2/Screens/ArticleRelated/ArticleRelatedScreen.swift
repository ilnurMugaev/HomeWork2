//
//  ArticleRelatedScreen.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

struct ArticleRelatedScreen: View {
    let article: Article
    @EnvironmentObject private var router: Router
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                CachedAsyncImage(url: URL(string: article.imageUrl ?? "")) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Color(.systemGray5)
                }
                .frame(height: 200)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal, 16)
                
                Text(article.title)
                    .font(.title3.bold())
                    .padding(.horizontal, 16)
                
                if let summary = article.summary {
                    Text(summary)
                        .font(.body)
                        .padding(.horizontal, 16)
                }
                
                if let url = URL(string: article.url) {
                    Link(destination: url) {
                        HStack {
                            Image(systemName: "safari")
                            Text("Открыть в браузере")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.horizontal, 16)
                }
                
                Spacer(minLength: 32)
            }
            .padding(.top, 16)
        }
        .navigationTitle("Подробнее")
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
    }
}
