//
//  AppCoordinator.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

@Observable
final class AppCoordinator {
    
    var appState: AppState = .logIn
    var userState: UserState = .unauthorized
    var tab: TabBarRouter = .main
    
    var homePath: NavigationPath = NavigationPath()
    var catalogPath: NavigationPath = NavigationPath()
    var profilePath: NavigationPath = NavigationPath()
    var registrationPath: NavigationPath = NavigationPath()
    
    let di: DIContainer
    
    // MARK: - Init
    init(di: DIContainer) {
        self.di = di
    }
    
    // PUSH
    func push(_ route: AppRoute) {
        switch route {
        case .catalog(let r): tab = .catalog; catalogPath.append(r)
        case .profile(let r): tab = .profile; profilePath.append(r)
        case .registration(let r): appState = .logIn; registrationPath.append(r)
        case .home(let r): tab = .main; homePath.append(r)
        }
    }
    
    // POP
    func pop(_ count: Int = 1, in tab: TabBarRouter? = nil) {
        let t = tab ?? self.tab
        switch t {
        case .catalog: if catalogPath.count >= count { catalogPath.removeLast(count) }
        case .profile: if profilePath.count >= count { profilePath.removeLast(count) }
        case .main: if homePath.count >= count { homePath.removeLast(count) }
        }
    }
    
    // POP TO ROOT
    func popToRoot(in tab: TabBarRouter? = nil) {
        let t = tab ?? self.tab
        switch t {
        case .catalog: catalogPath = NavigationPath()
        case .main: homePath = NavigationPath()
        case .profile: profilePath = NavigationPath()
        }
    }
}
