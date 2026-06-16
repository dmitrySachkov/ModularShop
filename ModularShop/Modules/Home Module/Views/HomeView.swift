//
//  HomeView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct HomeView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    let someName: String = "Dmitry"
    
    var body: some View {
        VStack {
            Text("Hi \(someName)!")
            
            Button {
                coordinator.push(.home(.some))
            } label: {
                Text("Go to next screen")
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            Button {
                let firstRoute = CatalogRouter.sections(0, "health", [])
                let secondRoute = CatalogRouter.products("hydration")
                coordinator.catalogPath.append(firstRoute)
                coordinator.catalogPath.append(secondRoute)
                coordinator.tab = .catalog
            } label: {
                Text("Simulate deep link")
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.red)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}

#Preview {
    HomeView()
}
