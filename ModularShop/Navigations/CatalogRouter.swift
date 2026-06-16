//
//  CatalogRouter.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

enum CatalogRouter: Hashable {
    case root
    case sections(Int, String, [CatalogSectionsModelElement])
    case products(String)
    case productDetails(Int)
}

