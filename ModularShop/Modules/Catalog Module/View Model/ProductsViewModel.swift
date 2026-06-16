//
//  ProductsViewModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

@MainActor
protocol ProductsViewModelProtocol: AnyViewModelProtocol {
    var viewState: ViewState { get }
    var title: String { get }
    var items: [ProductPreview] { get }
    func fetchData() async
    func setCatalogService() -> CatalogService
}

@MainActor
@Observable
final class ProductsViewModel: ProductsViewModelProtocol {
    var viewState: ViewState = .loading
    var title: String
    var items: [ProductPreview] = []
    
    private var catalogService: CatalogService
    
    init(title: String, catalogService: CatalogService) {
        self.title = title
        self.catalogService = catalogService
    }
    
    func fetchData() async {
        do {
            let data = try await catalogService.getSectionProducts(from: title)
            title = data.name ?? ""
            items = data.products
            viewState = .loaded
        } catch {
#if DEBUG
            print("Error fetching products: \(error)")
#endif
        }
    }
    
    func setCatalogService() -> CatalogService {
        return catalogService
    }
}
