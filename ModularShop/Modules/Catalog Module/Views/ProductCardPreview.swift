//
//  ProductCardPreview.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct ProductCardPreview: View {
    
    @State private var viewModel: ProductPreviewViewModelProtocol
    private var screenWidth: CGFloat {
        UIScreen.main.bounds.width
    }
    
    private var aspectRatio: CGFloat {
        9 / 16
    }
    
    init(viewModel: ProductPreviewViewModelProtocol) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        makeCard(viewModel.product.previewPicture,
                 title: viewModel.product.name,
                 price: String(format: "%.2f", viewModel.product.originalAmount ?? 0),
                 retailPrice: String(format: "%.2f", viewModel.product.retailAmount))
    }
}

extension ProductCardPreview {
    @ViewBuilder
    private func makeImage(_ icon: String) -> some View {
        let itemWidth: CGFloat = (screenWidth - 32 - 16) / 2
        let itemHeight: CGFloat = itemWidth * aspectRatio
        AsyncImage(url: URL(string: icon)) { image in
            image
                .resizable()
                .scaledToFill()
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
    }
    
    @ViewBuilder
    private func makeTitle(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .foregroundColor(.primary)
    }
    
    @ViewBuilder
    private func makePrice(_ price: String, retailPrice: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(price)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(retailPrice)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
    }
    
    @ViewBuilder
    private func makeCard(_ icon: String, title: String, price: String, retailPrice: String) -> some View {
        let cardWidth: CGFloat = (screenWidth - 32 - 16) / 2
        let topPadding: CGFloat = 8
        let titlePadding: CGFloat = 16
        let pricePadding: CGFloat = 8
        let spacing: CGFloat = 8
        let cardHeight: CGFloat = cardWidth * aspectRatio + topPadding + titlePadding + pricePadding + spacing + 60
        VStack(alignment: .leading) {
            makeImage(icon)
                .padding(.top, 8)
            makeTitle(title)
                .padding(.top, 16)
            makePrice(price, retailPrice: retailPrice)
                .padding(.vertical, 8)
        }
        .frame(width: cardWidth, height: cardHeight)
    }
}

#Preview {
    ProductCardPreview(viewModel: ProductPreviewViewModel(product: ProductPreview(code: 22022, name: "Some product", breadCrumbs: nil,  previewPicture: "", detailPictures: [], clubAmount: 2200.50, originalAmount: 0, retailAmount: 2500, currency: "RUB", isAvailable: true, bonuses: 0, badges: [], isFavorite: false), catalogService: CatalogService(networkManager: NetworkManager())))
}
