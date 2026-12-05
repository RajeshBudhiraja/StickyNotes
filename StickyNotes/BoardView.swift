//
//  BoardView.swift
//  StickyNotes
//
//  Created by Rajesh Budhiraja on 05/12/26.
//

import SwiftUI

struct BoardView: View {
    
    @State var boardModal: BoardModal
    
    var body: some View {
        board
            .clipShape(.rect(cornerRadius: 16))
            .padding()
    }
    
    @ViewBuilder
    private var board: some View {
        switch boardModal.material {
        case .cork:
            Image(.boardCork)
                .resizable()
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.corkBorder, lineWidth: 12)
                })
        case .glass:
            Color.glassBackground
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.glassBorder, lineWidth: 12)
                })
        case .linen:
            Color.linenBackground
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.linenBorder, lineWidth: 12)
                })
        case .slate:
            Color.slateBackground
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.slateBorder, lineWidth: 12)
                })
        }
    }
}
