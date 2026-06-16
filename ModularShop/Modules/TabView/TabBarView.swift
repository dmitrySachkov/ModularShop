//
//  TabBarView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct TabBarView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    
    var body: some View {
        @Bindable var coordinator = coordinator
        TabView(selection: $coordinator.tab) {
            NavigationStack(path: $coordinator.homePath) {
                coordinator.di.view(for: .home(.root), coordinator: coordinator)
                    .navigationDestination(for: HomeNavigationRouter.self) { route in
                        coordinator.di.view(for: .home(route), coordinator: coordinator)
                    }
            }
            .tabItem {
                Image(systemName: "house")
            }
            .tag(TabBarRouter.main)
            .environment(coordinator)
            
            NavigationStack(path: $coordinator.catalogPath) {
                coordinator.di.view(for: .catalog(.root), coordinator: coordinator)
                    .navigationDestination(for: CatalogRouter.self) { route in
                        coordinator.di.view(for: .catalog(route), coordinator: coordinator)
                    }
            }
            .tabItem {
                Image(systemName: "book")
            }
            .tag(TabBarRouter.catalog)
            .environment(coordinator)
            
            NavigationStack(path: $coordinator.profilePath) {
                coordinator.di.view(for: .profile(.root), coordinator: coordinator)
                    .navigationDestination(for: ProfileRouter.self) { route in
                        coordinator.di.view(for: .profile(route), coordinator: coordinator)
                    }
            }
            .tabItem {
                Image(systemName: "person")
            }
            .tag(TabBarRouter.profile)
            .environment(coordinator)
        }
    }
}

#Preview {
    TabBarView()
        .environment(AppAssembly.makeCoordinator())
}
