//
//  ContentView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
   
    
    var body: some View {
        Group {
            @Bindable var coordinator = coordinator
            switch coordinator.appState {
            case .firstEnter:
                EmptyView()
            case .mainTab:
                TabBarView()
                    .environment(coordinator)
            case .logIn:
                NavigationStack(path: $coordinator.registrationPath) {
                    coordinator.di.view(for: .registration(.login), coordinator: coordinator)
                        .navigationDestination(for: AuthNavigationRouter.self) { route in
                            coordinator.di.view(for: .registration(route), coordinator: coordinator)
                        }
                }
            }
        }
    }
}

extension ContentView {
  
}

#Preview {
    ContentView()
}
