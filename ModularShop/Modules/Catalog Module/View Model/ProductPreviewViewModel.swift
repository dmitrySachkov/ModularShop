//
//  ProductPreviewViewModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

protocol ProductPreviewViewModelProtocol: AnyViewModelProtocol {
    var product: ProductPreview { get set }
}

@Observable
final class ProductPreviewViewModel: ProductPreviewViewModelProtocol {
    var product: ProductPreview
    
    private var catalogService: CatalogService
    
    init(product: ProductPreview, catalogService: CatalogService) {
        self.product = product
        self.catalogService = catalogService
    }
}

