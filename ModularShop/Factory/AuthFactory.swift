//
//  AuthFactory.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

@MainActor
struct AuthFactory: FeatureFactory {
    typealias Route = AuthNavigationRouter
    
    let authService: AuthService

    func makeView(for route: AuthNavigationRouter, coordinator: AppCoordinator) -> AnyView {
        switch route {
        case .login:
            let vm = LogInViewModel(authService: authService, appCoordinator: coordinator)
            return LogInView(viewModel: vm).eraseToAnyView()
        case .firstLaunch:
            return EmptyView().eraseToAnyView()
        case .forgotPassword:
            return EmptyView().eraseToAnyView()
        case .registration:
            return EmptyView().eraseToAnyView()
        }
    }
}

//@MainActor
//final class AuthFactory: FeatureFactory {
//    
//    typealias Route = AuthNavigationRouter
//    
//    private let authService: AuthService
//    
//    weak var coordinator: AppCoordinator?
//    weak var viewModel: (any AnyViewModelProtocol)?
//    
//    init(authService: AuthService, coordinator: AppCoordinator?) {
//        self.authService = authService
//        self.coordinator = coordinator
//    }
//    
//    
//    func makeView(for route: AuthNavigationRouter) -> AnyView {
//        switch route {
//        case .firstLaunch:
//            EmptyView().eraseToAnyView()
//        case .registration:
//            EmptyView().eraseToAnyView()
//        case .login:
//            makeLoginView().eraseToAnyView()
//        case .forgotPassword:
//            EmptyView().eraseToAnyView()
//        }
//    }
//    
//    func makeViewModel() -> any AnyViewModelProtocol {
//        guard let coordinator = coordinator else { fatalError() }
//        return LogInViewModel(authService: authService, appCoordinator: coordinator)
//    }
//    
//    private func makeLoginView() -> some View {
//        guard let viewModel = makeViewModel() as? LogInViewModel else { fatalError() }
//        return LogInView(viewModel: viewModel)
//    }
//    
////    private func makeView() -> some View {
////        FeaturedSectionsView()
////    }
////    
////    private func makeSectionDetailView() -> some View {
////        SectionDetailView()
////    }
//}
