//
//  Dependencies.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

@MainActor
final class DIContainer {
    private var services: [ObjectIdentifier: Any] = [:]
    private var authFactory: AnyFeatureFactory<AuthNavigationRouter>!
    private var homeFactory: AnyFeatureFactory<HomeNavigationRouter>!
    private var catalogFactory: AnyFeatureFactory<CatalogRouter>!
    private var profileFactory: AnyFeatureFactory<ProfileRouter>!

    // services
    func register<T>(_ type: T.Type, _ value: T) {
        services[ObjectIdentifier(type)] = value
    }

    func resolve<T>(_ type: T.Type) -> T {
        services[ObjectIdentifier(type)] as! T
    }

    // factories
    func registerAuthFactory(_ factory: AnyFeatureFactory<AuthNavigationRouter>) { self.authFactory = factory }
    func registerCartFactory(_ factory: AnyFeatureFactory<CatalogRouter>) { self.catalogFactory = factory }
    func registerHomeFactory(_ factory: AnyFeatureFactory<HomeNavigationRouter>) { self.homeFactory = factory }
    func registerProfileFactory(_ factory: AnyFeatureFactory<ProfileRouter>) { self.profileFactory = factory }

    func view(for route: AppRoute, coordinator: AppCoordinator) -> AnyView {
        switch route {
        case .registration(let r):
            return authFactory.makeView(for: r, coordinator: coordinator)
        case .home(let r):
            return homeFactory.makeView(for: r, coordinator: coordinator)
        case .catalog(let r):
            return catalogFactory.makeView(for: r, coordinator: coordinator)
        case .profile(let r):
            return profileFactory.makeView(for: r, coordinator: coordinator)
        }
    }
}
