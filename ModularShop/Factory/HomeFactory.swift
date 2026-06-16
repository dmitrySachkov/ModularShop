//
//  HomeFactory.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

struct HomeFactory: FeatureFactory {
    typealias Route = HomeNavigationRouter
    
    let authService: AuthService

    func makeView(for route: HomeNavigationRouter, coordinator: AppCoordinator) -> AnyView {
        switch route {
        case .root:
            return HomeView().eraseToAnyView()
        case .some:
            let viewModel = SomeViewModel(authService: authService)
            return SomeView(viewModel: viewModel).eraseToAnyView()
        }
    }
}

