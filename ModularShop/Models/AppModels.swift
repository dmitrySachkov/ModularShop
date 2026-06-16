//
//  AppModels.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

enum UserState {
    case authorized
    case unauthorized
}

enum AppState {
    case firstEnter
    case logIn
    case mainTab
}

enum ViewState {
    case loading
    case loaded
}

