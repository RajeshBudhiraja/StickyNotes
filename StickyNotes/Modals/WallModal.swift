//
//  WallModal.swift
//  StickyNotes
//
//  Created by Rajesh Budhiraja on 05/12/26.
//

import SwiftUI

enum WallColors {
    case warmCream
    case galleryWhite
    case sage
    case clay
    case charcoal
    case walnut
    
    var color: Color {
        switch self {
        case .warmCream:
                .wallWarmCream
        case .galleryWhite:
                .wallGalleryWhite
        case .sage:
                .wallSage
        case .clay:
                .wallClay
        case .charcoal:
                .wallCharcoal
        case .walnut:
                .wallWalnut
        }
    }
}

enum WallImage {
    case oakSlats
    case ceramicTile
    case homeBrick
    
    var image: Image {
        switch self {
        case .oakSlats:
            Image(.wallWood)
        case .ceramicTile:
            Image(.wallTiles)
        case .homeBrick:
            Image(.wallBrick)
        }
    }
}

struct WallModal {
    var color: WallColors?
    var image: WallImage?
}
