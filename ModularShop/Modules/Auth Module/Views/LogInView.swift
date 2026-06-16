//
//  LogInView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

struct LogInView: View {
    
    @State private var viewModel: LogInViewModelProtocol
    
    init(viewModel: LogInViewModelProtocol) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        VStack(spacing: 16) {
            Text("LogIn")
                .font(.headline)
            
            TextField("Enter your club number", text: $viewModel.clubNumber)
                .padding(.horizontal, 24)
                .frame(height: 48)
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(style: StrokeStyle(lineWidth: 1))
                }
                .padding(.horizontal, 24)
            
            TextField("Enter your password", text: $viewModel.password)
                .padding(.horizontal, 24)
                .frame(height: 48)
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(style: StrokeStyle(lineWidth: 1))
                }
                .padding(.horizontal, 24)
            
            Button {
                Task {
                    await viewModel.logIn()
                }
            } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.red)
                    Text("LogIn")
                        .font(.headline)
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 24)
                .frame(height: 56)
            }
        }
        .task {
            await viewModel.checkSession()
        }
    }
}

#Preview {
    LogInView(viewModel: LogInViewModel(authService: AuthService(networkManager: NetworkManager()), appCoordinator: AppCoordinator(di: DIContainer())))
}
