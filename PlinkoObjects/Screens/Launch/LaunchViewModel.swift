import Foundation

class LaunchViewModel: ObservableObject {
    let gameNetworkManager: GameNetworkManagerProtocol
    
    init() {
        self.gameNetworkManager = GameNetworkManager()
    }
    
    func createPlayer() async -> Bool {
        guard UserDefaults.playerId == nil else { return true }
        do {
            let player = try await gameNetworkManager.createPlayer(name: nil, score: 0, image: nil)
            UserDefaults.playerId = player.id
            return true
        } catch {
            print("ERROR WHILE CREATING USER: \(error)")
            return false
        }
    }
    
    func updatePlayer() async {
        guard let userId = UserDefaults.playerId else { return }
        do {
            let _ = try await gameNetworkManager.updatePlayer(
                id: userId,
                name: nil,
                score: UserDefaults.pointsEarned,
                image: nil)
        } catch {
            print("ERROR WHILE UPDATING USER: \(error)")
        }
    }
}
