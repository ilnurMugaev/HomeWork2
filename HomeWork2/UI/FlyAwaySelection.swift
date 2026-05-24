//
//  FlyAwaySelection.swift
//  HomeWork2
//
//  Created by Ilnur Mugaev on 24.05.2026.
//

import SwiftUI

@MainActor
final class FlyAwaySelection<Item: Identifiable>: ObservableObject {
    @Published private(set) var flyingItemId: Item.ID?
    private var pendingAction: (() -> Void)?
    
    func isFlying(_ item: Item) -> Bool {
        flyingItemId == item.id
    }
    
    func select(_ item: Item, then action: @escaping () -> Void) {
        guard flyingItemId == nil else { return }
        flyingItemId = item.id
        pendingAction = action
    }
    
    func completeAnimation() {
        let action = pendingAction
        flyingItemId = nil
        pendingAction = nil
        action?()
    }
}
