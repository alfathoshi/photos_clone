//
//  Item.swift
//  photos
//
//  Created by Muhammad Bintang Al-Fath on 15/04/26.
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
