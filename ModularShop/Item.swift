//
//  Item.swift
//  ModularShop
//
//  Created by Dmitry Sachkov on 20.01.2026.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
