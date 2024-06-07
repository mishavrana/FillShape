import Foundation
import UIKit

class ProfileScreenViewModel: ObservableObject {
    @Published var user = UserDefaults.user
    
    let gameNetworkManager: GameNetworkManagerProtocol
    
    init() {
        gameNetworkManager = GameNetworkManager()
    }
    
    func setUserName(_ name: String) {
        UserDefaults.user.name = name
        
        Task {
            do {
                guard let playerId = UserDefaults.playerId else { return }
                let _ = try await gameNetworkManager.updatePlayer(
                    id: playerId,
                    name: UserDefaults.user.name,
                    score: nil,
                    imageURL: nil
                )
            } catch {
                print("ERROR WHILE UPDATING PROFILE \(error)")
            }
        }
    }
    
    func setUserProfileImage(image: UIImage) {
        if let data = image.pngData() {
            user.profileImageData = data
            UserDefaults.user.profileImageData = data
        }
    }
    
    func updateUser() {
        self.user = UserDefaults.user
    }
}
