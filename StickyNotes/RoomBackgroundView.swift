//
//  RoomBackgroundView.swift
//  StickyNotes
//
//  Created by Rajesh Budhiraja on 05/12/26.
//

import SwiftUI

struct RoomBackgroundView: View {
    
    var roomModal: RoomModal
    
    var body: some View {
        if let wallColor = roomModal.wall.color {
            wallColor
                .ignoresSafeArea(.all)
        } else if let image = roomModal.wall.image {
            image
                .resizable()
                .ignoresSafeArea(.all)
        }
    }
}
