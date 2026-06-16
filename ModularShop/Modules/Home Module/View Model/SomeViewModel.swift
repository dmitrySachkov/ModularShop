//
//  SomeViewModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

@MainActor
protocol SomeViewModelProtocol: AnyViewModelProtocol {
    var isLoggedIn: Bool { get set }
    var viewState: ViewState { get set }
    func logout() async
}

@MainActor
@Observable
final class SomeViewModel: SomeViewModelProtocol {
    
    private let authService: AuthService
    var isLoggedIn: Bool = true
    var viewState: ViewState = .loaded
    
    init(authService: AuthService) {
        self.authService = authService
    }
    
    func logout() async {
        viewState = .loading
        do {
            try await authService.logOut()
            isLoggedIn = false
            viewState = .loaded
        } catch {
#if DEBUG
            print("Error: \(error)")
#endif
        }
    }
}

