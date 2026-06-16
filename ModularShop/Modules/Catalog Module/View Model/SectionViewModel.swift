//
//  SectionViewModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

@MainActor
protocol SectionViewModelProtocol: AnyViewModelProtocol {
    var title: String { get }
    var items: [CatalogSectionsModelElement] { get }
    var viewState: ViewState { get set }
    func getCatalog() async
}

@MainActor
@Observable
final class SectionViewModel: SectionViewModelProtocol {
    let id: Int
    let title: String
    var viewState: ViewState = .loading
    var items: [CatalogSectionsModelElement] = []
    
    private var catalogService: CatalogService
    
    init(id: Int, title: String, catalogService: CatalogService, items: [CatalogSectionsModelElement]) {
        self.id = id
        self.title = title
        self.catalogService = catalogService
        self.items = items
    }
    
    func getCatalog() async {
        do {
            let response = try await catalogService.getCatalogSections()
            items = response.filter { $0.parent == id }
            viewState = .loaded
#if DEBUG
            print("All good")
#endif
        } catch {
#if DEBUG
            print("Error: \(error)")
#endif
        }
    }
}
