import Foundation

struct Player: Codable, Identifiable {
    var id: String
    var name: String?
    var imageURL: String?
    var score: Int
}
