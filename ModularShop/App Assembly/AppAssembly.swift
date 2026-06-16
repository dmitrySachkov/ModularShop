//
//  AppAssembly.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

@MainActor
enum AppAssembly {
    static func makeDI() -> DIContainer {
        let di = DIContainer()
        let networkManager: NetworkServiceProtocol = MockNetworkService()
        
        // services
        let authService = AuthService(networkManager: networkManager)
        let catalogService = CatalogService(networkManager: networkManager)
        di.register(AuthService.self, authService)
        di.register(CatalogService.self, catalogService)

        // factories
        di.registerAuthFactory(.init(AuthFactory(authService: authService)))
        di.registerHomeFactory(.init(HomeFactory(authService: authService)))
        di.registerCartFactory(.init(CatalogFactory(catalogService: catalogService)))
        di.registerProfileFactory(.init(ProfileFactory(authService: authService)))

        return di
    }

    static func makeCoordinator() -> AppCoordinator {
        AppCoordinator(di: makeDI())
    }
}
