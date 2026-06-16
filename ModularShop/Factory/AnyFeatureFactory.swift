//
//  AnyFeatureFactory.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

@MainActor
protocol FeatureFactory {
    associatedtype Route: Hashable
    func makeView(for route: Route, coordinator: AppCoordinator) -> AnyView
}

@MainActor
struct AnyFeatureFactory<Route: Hashable> {
    private let _make: (Route, AppCoordinator) -> AnyView

    init<F: FeatureFactory>(_ factory: F) where F.Route == Route {
        self._make = factory.makeView
    }

    func makeView(for route: Route, coordinator: AppCoordinator) -> AnyView {
        _make(route, coordinator)
    }
}
