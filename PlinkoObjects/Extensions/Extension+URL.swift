import Foundation

extension URL {
    static var initialURL = "https://plin-shape-backend-38eb7ed826bb.herokuapp.com"
    
    static var login: URL {
        URL(string: "\(URL.initialURL)/login")!
    }
    
    static var getAllPlayers: URL {
        URL(string: "\(URL.initialURL)/api/players")!
    }
    
    static func player(id: Int) -> URL {
        URL(string: "\(URL.initialURL)/api/player/\(id)")!
    }
    
    static var createPlayer: URL {
        URL(string: "\(URL.initialURL)/api/players")!
        
    }
    
    static func updatePlayer(id: Int) -> URL {
        URL(string: "\(URL.initialURL)/api/players/\(id)")!
    }
    
    static func deletePlayer(id: Int) -> URL {
        URL(string: "\(URL.initialURL)/api/players/\(id)")!
    }
    
    static func postScore(value: Int) -> URL {
        URL(string: "\(URL.initialURL)/score/\(value)")!
    }
}
