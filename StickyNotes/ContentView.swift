import SwiftUI
import Playgrounds

struct ContentView: View {
    
    private let boardModal = BoardModal(material: .slate, size: .office)
    private let wallModal = WallModal(color: .sage)
    
    var body: some View {
        let boardSize = boardModal.size.size
        
        return ZStack {
            RoomBackgroundView(wallModal: wallModal)
            ScrollView([.horizontal, .vertical]) {
                BoardView(boardModal: boardModal)
                    .frame(width: boardSize.width, height: boardSize.height)
                    .padding()

            }
            .scrollIndicators(.never)
        }
    }
}

#Preview {
    ContentView()
}
