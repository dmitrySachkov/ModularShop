//
//  ContentViewModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

@MainActor
@Observable
final class ContentViewModel {
    var coordinator: AppCoordinator
    
    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
    }
    
}

