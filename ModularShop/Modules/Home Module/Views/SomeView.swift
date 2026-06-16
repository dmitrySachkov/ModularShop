//
//  SomeView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct SomeView: View {
    @Environment(AppCoordinator.self) private var coordinator
    @State private var viewModel: SomeViewModelProtocol
    
    init(viewModel: SomeViewModelProtocol) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        Group {
            switch viewModel.viewState {
            case .loading:
                ProgressView()
            case .loaded:
                VStack {
                    Text("This is SomeView")
                    
                    Button {
                        coordinator.popToRoot()
                    } label: {
                        Text("Go back")
                            .foregroundStyle(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    Button {
                        let firstRoute = CatalogRouter.sections(0, "health", [])
                        coordinator.catalogPath.append(firstRoute)
                        coordinator.tab = .catalog
                    } label: {
                        Text("Simulate deep link")
                            .foregroundStyle(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    Button {
                        Task {
                            await viewModel.logout()
                        }
                    } label: {
                        Text("Simulate logout")
                            .foregroundStyle(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color.red)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
        }
        .onChange(of: viewModel.isLoggedIn) { oldValue, newValue in
            if newValue == false {
                coordinator.appState = .logIn
                coordinator.userState = .unauthorized
            }
        }
    }
}

#Preview {
    SomeView(viewModel: SomeViewModel(authService: AuthService(networkManager: NetworkManager())))
        .environment(AppCoordinator(di: DIContainer()))
}
