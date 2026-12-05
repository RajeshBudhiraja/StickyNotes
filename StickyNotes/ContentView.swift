import SwiftUI
import Playgrounds

struct ContentView: View {
    
    private let boardModal = BoardModal(material: .glass, size: .office)
    private let wallModal = WallModal(image: .homeBrick)
    
    private var onMicTap: () -> Void = {
        print("Mic Tapped")
    }
    
    private var onPasteTap: () -> Void = {
        print("Paste Tapped")
    }
    
    private var onNewNoteTap: () -> Void = {
        print("Note Tapped")
    }
    
    var body: some View {
        let boardSize = boardModal.size.size
        
        return ZStack {
            RoomBackgroundView(wallModal: wallModal)
            ScrollView([.horizontal, .vertical]) {
                BoardView(boardModal: boardModal)
                    .frame(width: boardSize.width, height: boardSize.height)
                    .padding()
                
            }
            .safeAreaInset(edge: .bottom) {
                BottomInputView(onMicTap: onMicTap, onPasteTap: onPasteTap, onNewNoteTap: onNewNoteTap)
            }
            .scrollIndicators(.never)
        }
    }
}

#Preview {
    ContentView()
}
