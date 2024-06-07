import Foundation
import UIKit

struct User: Codable {
    var name: String
    var profileImageData: Data?
}

extension User {
    
    var profileImage: UIImage? {
        if let profileImageData {
            return UIImage(data: profileImageData)
        }
        return nil
    }
}

