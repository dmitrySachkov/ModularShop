//
//  AppRouter.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

enum AppRoute: Hashable {
    case registration(AuthNavigationRouter)
    case home(HomeNavigationRouter)
    case catalog(CatalogRouter)
    case profile(ProfileRouter)
}
