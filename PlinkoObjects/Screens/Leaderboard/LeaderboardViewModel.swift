import Foundation
import SwiftUI

@MainActor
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
                withAnimation {
                    leaders = players.map { Leader(player: $0)}
                }
            } catch {
                print("ERROR WHILE GETTING LEADERS: \(error)")
            }
        }
    }
}
