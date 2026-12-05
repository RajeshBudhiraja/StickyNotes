//
//  BoardModal.swift
//  StickyNotes
//
//  Created by Rajesh Budhiraja on 05/12/26.
//

import Foundation

enum BoardSize {
    case office
    case wall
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
