//
//  CatalogFactory.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

struct CatalogFactory: FeatureFactory {
    typealias Route = CatalogRouter

    let catalogService: CatalogService
    
    func makeView(for route: CatalogRouter, coordinator: AppCoordinator) -> AnyView {
        switch route {
        case .root:
            let viewModel = HomeViewModel(catalogService: catalogService)
            return CatalogView(viewModel: viewModel).eraseToAnyView()
        case .sections(let id, let title, let items):
            let viewModel = SectionViewModel(id: id, title: title, catalogService: catalogService, items: items)
            return SectionsView(viewModel: viewModel).eraseToAnyView()
        case .products(let code):
            let viewModel: ProductsViewModel = .init(title: code, catalogService: catalogService)
            return ProductsView(viewModel: viewModel).eraseToAnyView()
        case .productDetails(let id):
            return EmptyView().eraseToAnyView()
        }
    }
}

