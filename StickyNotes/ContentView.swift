import SwiftUI
import Playgrounds

struct ContentView: View {
    
    private let roomModal = RoomModal(wall: .init(color: .red), board: .init(material: .cork, size: .office))
    
    var body: some View {
        RoomBackgroundView(roomModal: roomModal)
    }
}

#Preview {
    ContentView()
}
