//
//  CatalogView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct CatalogView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    @State private var viewModel: HomeViewModelProtocol
    
    private var screenWidth: CGFloat {
        UIScreen.main.bounds.width
    }
    
    private var aspectRatio: CGFloat {
        9 / 16
    }
    
    init(viewModel: HomeViewModelProtocol) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        Group {
            switch viewModel.viewState {
            case .loading:
                ProgressView()
            case .loaded:
                makeContent()
            }
        }
        .task {
            await viewModel.getCatalog()
        }
        .onChange(of: viewModel.viewState) { oldValue, newValue in
            print("View state changed: \(oldValue) -> \(newValue)")
        }
    }
}

extension CatalogView {
    @ViewBuilder
    private func makeContent() -> some View {
        let columns = [GridItem(.flexible()), GridItem(.flexible())]
        ScrollView(.vertical) {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(viewModel.parentSections, id: \.id) { item in
                    Button {
                        let childSections = viewModel.getSectionCategories(from: item.id)
                        if childSections.isEmpty {
                            print(item.id)
                            coordinator.push(.catalog(.productDetails(item.id)))
                        } else {
                            print(item.name)
                            coordinator.push(.catalog(.sections(item.id, item.name, childSections)))
                        }
                    } label: {
                        makeGridView(icon: item.picture,
                                     title: item.name)
                    }
                }
            }
            .padding(.vertical, 12)
        }
    }
    
    @ViewBuilder
    private func makeGridView(icon: String, title: String) -> some View {
        let itemWidth: CGFloat = (screenWidth - 32 - 16) / 2
        let itemHeight: CGFloat = itemWidth * aspectRatio
        let cardHeight: CGFloat = itemHeight + 16 + 20
        VStack(alignment: .leading, spacing: 16) {
            AsyncImage(url: URL(string: icon)) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: itemWidth, height: itemHeight)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            } placeholder: {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.foreground)
                    Image(systemName: "rectangle.slash")
                        .font(.headline)
                        .frame(width: 80, height: 80)
                }
                .frame(width: itemWidth, height: itemHeight)
            }
            
            Text(title)
                .font(.caption)
                .foregroundColor(.black)
        }
        .frame(width: itemWidth, height: cardHeight)
    }
}

#Preview {
    CatalogView(viewModel: HomeViewModel(catalogService: CatalogService(networkManager: NetworkManager())))
}
