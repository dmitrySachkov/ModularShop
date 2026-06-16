//
//  ProductsView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct ProductsView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    @State private var viewModel: ProductsViewModelProtocol
    
    init(viewModel: ProductsViewModelProtocol) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        Group {
            switch viewModel.viewState {
            case .loading:
                ProgressView()
            case .loaded:
                VStack(alignment: .leading) {
                    Text(viewModel.title)
                        .font(.headline)
                    makeContent()
                }
                .padding(.horizontal, 16)
            }
        }
        .task {
            await viewModel.fetchData()
        }
    }
}

extension ProductsView {
    @ViewBuilder
    private func makeContent() -> some View {
        ScrollView(.vertical) {
            makeProducts()
        }
    }
    
    @ViewBuilder
    private func makeProducts() -> some View {
        let columns = [GridItem(.flexible()), GridItem(.flexible())]
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(viewModel.items, id: \.id) { item in
                    Button {
                        
                    } label: {
                        makeGridView(item)
                    }
                }
            }
            .padding(.vertical, 12)
    }
    
    @ViewBuilder
    private func makeGridView(_ product: ProductPreview) -> some View {
        let vm = ProductPreviewViewModel(product: product, catalogService: viewModel.setCatalogService())
        ProductCardPreview(viewModel: vm)
    }
}

#Preview {
    ProductsView(viewModel: ProductsViewModel(title: "Some title", catalogService: CatalogService(networkManager: NetworkManager())))
        .environment(AppCoordinator(di: DIContainer()))
}
