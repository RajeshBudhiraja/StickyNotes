//
//  RoomBackgroundView.swift
//  StickyNotes
//
//  Created by Rajesh Budhiraja on 05/12/26.
//

import SwiftUI

struct RoomBackgroundView: View {
    
    @State var wallModal: WallModal
    
    var body: some View {
        if let wallColor = wallModal.color?.color {
            wallColor
                .ignoresSafeArea(.all)
        } else if let image = wallModal.image?.image {
            image
                .resizable()
                .ignoresSafeArea(.all)
        }
    }
}
