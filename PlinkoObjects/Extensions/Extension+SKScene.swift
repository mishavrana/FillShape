import Foundation
import SpriteKit

extension SKScene {
    func removeNodeWithName(name: String) {
        if let node = self.childNode(withName: name) {
            node.removeFromParent()
        }
    }
}

