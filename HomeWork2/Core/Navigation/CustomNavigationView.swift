//
//  CustomNavigationView.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

struct CustomNavigationView<Root: View>: View {
    @EnvironmentObject private var router: Router
    private let root: () -> Root
    
    init(@ViewBuilder root: @escaping () -> Root) {
        self.root = root
    }
    
    var body: some View {
        NavigationStack(path: $router.path) {
            root()
                .navigationDestination(for: Route.self) { route in
                    destination(for: route)
                }
        }
    }
    
    @ViewBuilder
    private func destination(for route: Route) -> some View {
        switch route {
        case .articleDetail(let article):
            ArticleDetailScreen(article: article)
        case .articleRelated(let article):
            ArticleRelatedScreen(article: article)
        }
    }
}
