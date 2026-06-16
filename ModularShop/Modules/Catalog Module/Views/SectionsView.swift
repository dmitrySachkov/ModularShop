//
//  SectionsView.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct SectionsView: View {
    
    @Environment(AppCoordinator.self) private var coordinator
    @State private var viewModel: SectionViewModelProtocol
    
    init(viewModel: SectionViewModelProtocol) {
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
            if viewModel.items.isEmpty {
                await viewModel.getCatalog()
            } else {
                viewModel.viewState = .loaded
            }
        }
    }
}

extension SectionsView {
    @ViewBuilder
    private func makeContent() -> some View {
        VStack(alignment: .leading) {
            makeTitle()
            makeSectionList()
        }
        .padding(.horizontal, 16)
    }
    @ViewBuilder
    private func makeTitle() -> some View {
        Text(viewModel.title)
            .font(.title)
            .foregroundStyle(.secondary)
    }
    
    @ViewBuilder
    private func makeSectionList() -> some View {
        List {
            ForEach(viewModel.items, id: \.id) { item in
                Button {
                    coordinator.push(.catalog(.products(item.code)))
                } label: {
                    HStack {
                        Text(item.name)
                            .foregroundStyle(.black)
                            .font(.headline)
                        Spacer()
                        
                        Image(systemName: "chevron.forward")
                            .font(.title3)
                            .tint(.black)
                    }
                    .frame(height: 48, alignment: .center)
                }
            }
        }
        .listStyle(.plain)
    }
}

#Preview {
    SectionsView(viewModel: SectionViewModel(id: 0, title: "Colovada", catalogService: CatalogService(networkManager: NetworkManager()), items: []))
}
