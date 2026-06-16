//
//  SectionModel.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 21.01.2026.
//

import SwiftUI

struct SectionModel: Codable {
    let title: String
    let icon: String
}

struct ProductPreview: Codable, Identifiable, Hashable {
    let code: Int
    let name: String
    let breadCrumbs: String?
    let previewPicture: String
    let detailPictures: [String]?
    let clubAmount: Double
    let originalAmount: Double?
    let retailAmount: Double
    let currency: String
    let isAvailable: Bool?
    let bonuses: Double
    let badges: [Badge]
    var isFavorite: Bool
    
    var id: Int { code }
}

struct Badge: Codable, Hashable {
    let text: String
    let backgroundColor: String
    let textColor: String
    let type: String?
}
