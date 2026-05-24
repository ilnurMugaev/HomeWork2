//
//  RootView.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

struct RootView: View {
    @StateObject private var router = Router()
    
    var body: some View {
        CustomNavigationView {
            ArticleListScreen()
        }
        .environmentObject(router)
    }
}

#Preview {
    RootView()
}
