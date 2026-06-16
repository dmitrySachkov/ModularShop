//
//  CatalogService.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

enum CatalogError: Error {
    case emptyData
}

final class CatalogService {
    
    private let networkManager: NetworkServiceProtocol
    
    init(networkManager: NetworkServiceProtocol) {
        self.networkManager = networkManager
    }
    
    func getCatalogSections() async throws -> [CatalogSectionsModelElement] {
        do {
            let response = try await networkManager.request(CatalogSectionsRouter(),
                                                            useCache: false,
                                                            cacheTTL: 300,
                                                            type: CatalogSectionsModel.self)
            return response.data
        } catch {
#if DEBUG
            print("Error:", error)
#endif
            throw error
        }
    }
    
    func getSectionProducts(from id: String) async throws -> ProductPreviewData {
        do {
            let response = try await networkManager.request(CatalogSectionProductsRouter(id: id),
                                                            useCache: false,
                                                            cacheTTL: 300,
                                                            type: APIResponse<ProductPreviewData>.self)
            guard let productsPreviewData = response.data else { throw CatalogError.emptyData }
            return productsPreviewData
        } catch {
#if DEBUG
            print("Error:", error)
#endif
            throw error
        }
    }
}
