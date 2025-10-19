import Foundation
import UIKit

struct Leader {
    var id: String
    var image: UIImage?
    var name: String
    var score: Int
    
    init(id: String, image: UIImage? = nil, name: String, score: Int) {
        self.id = id
        self.image = image
        self.name = name
        self.score = score
    }
    
    init(player: Player) {
        self.id = player.id
        self.image = player.id == UserDefaults.playerId ? UserDefaults.user.profileImage : nil
        self.name = player.name ?? "User: \(id)"
        self.score = player.score
    }
}

extension Leader: Identifiable, Hashable { }

extension Leader {
    static var mockLeaders: [Leader] {
        var leaders = [Leader]()
        
        for i in 1...10 {
            let leader = Leader(id: String(i), name: "Leader \(i)", score: i * 100)
            leaders.append(leader)
        }
        
        return leaders
    }
}
