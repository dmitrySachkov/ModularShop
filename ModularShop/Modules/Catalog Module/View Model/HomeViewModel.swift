//
//  HomeViewModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

protocol HomeViewModelProtocol: AnyViewModelProtocol {
    var viewState: ViewState { get set }
    var catalogTree: [CatalogSectionsModelElement] { get set }
    var parentSections: [CatalogSectionsModelElement] { get set }
    func getCatalog() async
    func getSectionCategories(from id: Int) -> [CatalogSectionsModelElement]
}

@Observable
final class HomeViewModel: HomeViewModelProtocol {
    
    private var catalogService: CatalogService
    
    var viewState: ViewState = .loading
    var catalogTree: [CatalogSectionsModelElement] = []
    var parentSections: [CatalogSectionsModelElement] = []
    
    init(catalogService: CatalogService) {
        self.catalogService = catalogService
    }
    
    func getCatalog() async {
        do {
            let response = try await catalogService.getCatalogSections()
            catalogTree = response
            parentSections = response.filter { $0.parent == 0 }
            viewState = .loaded
#if DEBUG
            print("All good getCatalog")
#endif
        } catch {
#if DEBUG
            print("Error: \(error)")
#endif
        }
    }
    
    func getSectionCategories(from id: Int) -> [CatalogSectionsModelElement] {
        catalogTree.filter { $0.parent == id }
    }
}

