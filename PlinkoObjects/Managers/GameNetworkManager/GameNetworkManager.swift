import Foundation
import FirebaseFirestore
import FirebaseStorage
import UIKit

protocol GameNetworkManagerProtocol {
    func getPlayers() async throws -> [Player]
    func getPlayer(id: String) async throws -> Player?
    func createPlayer(name: String?, score: Int, image: UIImage?) async throws -> Player
    func updatePlayer(id: String, name: String?, score: Int?, image: UIImage?) async throws -> Player?
    func deletePlayer(id: String) async throws
}

class GameNetworkManager: GameNetworkManagerProtocol {
    private let db = Firestore.firestore()
    private let storage = Storage.storage()
    private let playersCollection = "players"
    
    func getPlayers() async throws -> [Player] {
        let snapshot = try await db.collection(playersCollection).getDocuments()
        return snapshot.documents.compactMap { doc in
            var player = try! doc.data(as: PlayerDTO.self).mapped()
            player.id = doc.documentID
            return player
        }
    }
    
    func getPlayer(id: String) async throws -> Player? {
        let doc = try await db.collection(playersCollection).document(id).getDocument()
        var player = try doc.data(as: Player.self)
        player.id = doc.documentID
        return player
    }
    
    func createPlayer(name: String?, score: Int = 0, image: UIImage?) async throws -> Player {
        var data: [String: Any] = [
            "name": name as Any,
            "score": score
        ]
        
        var imageUrl: String? = nil
        if let image = image {
            imageUrl = try await uploadImage(image)
            data["imageURL"] = imageUrl
        }
        
        let ref = try await db.collection(playersCollection).addDocument(data: data)
        
        let player = Player(
            id: ref.documentID,
            name: name,
            imageURL: imageUrl,
            score: score
        )
        
        return player
    }
    
    func updatePlayer(id: String, name: String?, score: Int?, image: UIImage?) async throws -> Player? {
        var updates: [String: Any] = [:]
        if let name = name {
            updates["name"] = name
        }
        if let score = score {
            updates["score"] = score
        }
        if let image = image {
            let imageUrl = try await uploadImage(image)
            updates["imageURL"] = imageUrl
        }
        guard !updates.isEmpty else { 
            // Nothing to update
            return try await getPlayer(id: id)
        }

        try await db.collection(playersCollection).document(id).updateData(updates)
        return try await getPlayer(id: id)
    }
    
    func deletePlayer(id: String) async throws {
        try await db.collection(playersCollection).document(id).delete()
        UserDefaults.standard.removeObject(forKey: "player")
    }
    
    // MARK: - Helpers
    private func uploadImage(_ image: UIImage) async throws -> String {
        let data = image.jpegData(compressionQuality: 0.8)!
        let fileName = UUID().uuidString + ".jpg"
        let ref = storage.reference().child("player_images/\(fileName)")
        _ = try await ref.putDataAsync(data)
        let url = try await ref.downloadURL()
        return url.absoluteString
    }
}
