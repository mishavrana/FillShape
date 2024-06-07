import Foundation

class LaunchViewModel: ObservableObject {
    let gameNetworkManager: GameNetworkManagerProtocol
    
    init() {
        self.gameNetworkManager = GameNetworkManager()
    }
    
    func createPlayer() async -> Bool {
        guard UserDefaults.playerId == nil else { return false }
        do {
            let player = try await gameNetworkManager.createPlayer(name: nil, score: "0", imageURL: nil)
            if let player { UserDefaults.playerId = player.id }
        } catch {
            print("ERROR WHILE CREATING USER: \(error)")
        }
        
        return true
    }
    
    func updatePlayer() async {
        guard let userId = UserDefaults.playerId else { return }
        do {
            let _ = try await gameNetworkManager.updatePlayer(
                id: userId,
                name: nil,
                score: "\(UserDefaults.pointsEarned)",
                imageURL: nil)
        } catch {
            print("ERROR WHILE UPDATING USER: \(error)")
        }
    }
}
