//
//  BoardModal.swift
//  StickyNotes
//
//  Created by Rajesh Budhiraja on 05/12/26.
//

import Foundation

enum BoardSize: String, Codable, CaseIterable {
    case office
    case wall
    
    var size: CGSize {
        switch self {
        case .office: CGSize(width: 1140, height: 760)
        case .wall:   CGSize(width: 1800, height: 1080)
        }
    }
    
    var width: CGFloat {
        size.width
    }
    
    var height: CGFloat {
        size.height
    }
    
    var label: String {
        switch self {
        case .office: #"36"×24" Office"#
        case .wall:   #"60"×36" Wall"#
        }
    }
}

enum BoardMaterial {
    case cork
    case linen
    case glass
    case slate
}

struct BoardModal {
    let id: UUID = .init()
    let material: BoardMaterial
    let size: BoardSize
}
