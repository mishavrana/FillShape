import Foundation
import UIKit

protocol GameNetworkManagerProtocol {
    func getPlayers() async throws -> [Player]?
    func getPlayer(id: Int) async throws -> Player?
    func createPlayer(name: String?, score: String, imageURL: String?) async throws -> Player?
    func updatePlayer(id: Int, name: String?, score: String?, imageURL: String?) async throws -> Player?
    func deletePlayer(id: Int) async throws
}

class GameNetworkManager: GameNetworkManagerProtocol {
    
    func getPlayers() async throws -> [Player]? {
        let url = URL.getAllPlayers
        let request = URLRequest(url: url)
        
        let players: [Player]? = try await URLSession.shared.get(request: request)
        
        return players
    }
    
    func getPlayer(id: Int) async throws -> Player? {
        let url = URL.player(id: id)
        let request = URLRequest(url: url)
        
        let player: Player? = try await URLSession.shared.get(request: request)
        return player
    }
    
    func createPlayer(name: String?, score: String = "0", imageURL: String?) async throws -> Player? {
        let url = URL.createPlayer
        let request = URLRequest(url: url)
        
        var multiparts: [MultiPartRequest] = []
        
        if let name {
            multiparts.append(
                MultiPartRequest(key: "name", value: name, type: .text, mimeType: .none)
            )
        }
        
        multiparts.append(
            MultiPartRequest(key: "score", value: score, type: .text, mimeType: .none)
        )
        
        if let imageURL {
            multiparts.append(
                MultiPartRequest(key: "image", value: imageURL, type: .text, mimeType: .none)
            )
        }
        
        let player: Player? = try await URLSession.shared.postMultiPart(
            multipart: multiparts,
            request: request
        )
        
        return player
    }
    
    func updatePlayer(id: Int, name: String?, score: String?, imageURL: String?) async throws -> Player? {
        let url = URL.updatePlayer(id: id)
        let request = URLRequest(url: url)
        
        var multiparts: [MultiPartRequest] = []
        
        if let name {
            multiparts.append(
                MultiPartRequest(key: "name", value: name, type: .text, mimeType: .text)
            )
        }
        
        if let score {
            multiparts.append(
                MultiPartRequest(key: "score", value: score, type: .text, mimeType: .text)
            )
        }
        
        if let imageURL {
            multiparts.append(
                MultiPartRequest(key: "image", value: imageURL, type: .text, mimeType: .text)
            )
        }
        
        let player: Player? = try await URLSession.shared.patchMultiPart(
            multipart: multiparts,
            request: request
        )
        
        return player
    }
    
    func deletePlayer(id: Int) async throws {
        let url = URL.deletePlayer(id: id)
        let request = URLRequest(url: url)
        
        try await URLSession.shared.delete(request: request)
        UserDefaults.standard.removeObject(forKey: "player")
    }
}
