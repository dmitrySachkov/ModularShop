//
//  LogInViewModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI
import Observation

typealias AnyViewModelProtocol = AnyObject & Observable

@MainActor
protocol LogInViewModelProtocol: AnyViewModelProtocol {
    var password: String { get set }
    var clubNumber: String { get set }
    var isLoggedInError: Bool { get set }
    
    func checkSession() async
    func logIn() async
}

@MainActor
@Observable
final class LogInViewModel: LogInViewModelProtocol {
    
    private var authService: AuthService
    private var appCoordinator: AppCoordinator
    
    var password: String = ""
    var clubNumber: String = ""
    var isLoggedInError: Bool = false
    
    init(authService: AuthService, appCoordinator: AppCoordinator) {
        self.authService = authService
        self.appCoordinator = appCoordinator
    }
    
    func checkSession() async {
        do {
            let isSession = try await authService.start()
            if isSession {
                appCoordinator.appState = .mainTab
                appCoordinator.userState = .authorized
            }
        } catch {
#if DEBUG
            print("Error: \(error)")
#endif
            await authService.openSession()
        }
    }
    
    func logIn() async {
        do {
            let user = try await authService.logIn(with: clubNumber, and: password)
            if user != nil {
                appCoordinator.appState = .mainTab
                appCoordinator.userState = .authorized
            }
        } catch {
#if DEBUG
            print("Error logging in: \(error)")
#endif
            isLoggedInError = true
        }
    }
}

