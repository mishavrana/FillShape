import Foundation
import SwiftUI

class LeaderboardViewModel: ObservableObject {
    
    @Published var leaders: [Leader] = []
    
    var sortedLeaders: [Leader] {
        self.leaders.filter{ $0.score > 0 }.sorted { $0.score > $1.score }
    }
    
    let gameNetworkManger: GameNetworkManagerProtocol
    
    init() {
        self.gameNetworkManger = GameNetworkManager()
    }
    
    func getLeaders() {
        Task {
            do {
                let players = try await gameNetworkManger.getPlayers()
                if let players {
                    DispatchQueue.main.async { [weak self] in
                        withAnimation {
                            self?.leaders = players.map { Leader(player: $0)}
                        }
                    }
                }
            } catch {
                print("ERROR WHILE GETTING LEADERS: \(error)")
            }
        }
    }
}
