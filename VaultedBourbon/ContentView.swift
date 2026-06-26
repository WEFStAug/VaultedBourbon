import SwiftUI

struct ContentView: View {
    var body: some View {
        BottleListView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: BourbonBottle.self, inMemory: true)
}
