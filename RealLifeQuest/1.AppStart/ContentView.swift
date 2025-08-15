import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        OverviewView()
            .environmentObject(appState)
    }
}

#Preview {
    ContentView().environmentObject(AppState())
}
