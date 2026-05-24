//
//  Router.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

enum Route: Hashable {
    case articleDetail(Article)
    case articleRelated(Article)
}

@MainActor
final class Router: ObservableObject {
    @Published var path = NavigationPath()
    
    func showDetail(_ article: Article) {
        path.append(Route.articleDetail(article))
    }
    
    func showRelated(_ article: Article) {
        path.append(Route.articleRelated(article))
    }
    
    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func goHome() {
        path = NavigationPath()
    }
}
