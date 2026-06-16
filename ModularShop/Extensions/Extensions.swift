//
//  Extensions.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import SwiftUI

// MARK: - AnyView Helper Extension
extension View {
    func eraseToAnyView() -> AnyView {
        AnyView(self)
    }
}

