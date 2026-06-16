//
//  ProfileFactory.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

struct ProfileFactory: FeatureFactory {
    typealias Route = ProfileRouter
    
    let authService: AuthService

    func makeView(for route: ProfileRouter, coordinator: AppCoordinator) -> AnyView {
        switch route {
        case .root:
            return EmptyView().eraseToAnyView()
        case .account:
            return EmptyView().eraseToAnyView()
        case .documents:
            return EmptyView().eraseToAnyView()
        case .settings:
            return EmptyView().eraseToAnyView()
        }
    }
}
