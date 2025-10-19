import SwiftUI

struct ContentView: View {
    @StateObject private var launchViewModel = LaunchViewModel()
    
    @State private var isAuthorized = false
    
    let authManager = AuthManager.shared
    
    var body: some View {
        if isAuthorized {
            NavigationView {
                HomeScreen()
                    .task { await launchViewModel.updatePlayer() }
            }
            .navigationViewStyle(.stack)
        } else {
            LaunchScreen()
                .task { await authorize() }
        }
    }
    
    private func authorize() async {
        let createdPlayer = await launchViewModel.createPlayer()
        
        if createdPlayer {
            isAuthorized = true
        }
    }
}

#Preview {
    ContentView()
}
