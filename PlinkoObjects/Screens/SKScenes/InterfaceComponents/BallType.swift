import Foundation

enum BallType: String, CaseIterable {
    case small, medium, big
}

extension BallType {
    var radius: CGFloat {
        switch self {
        case .small: return 5
        case .medium: return 10
        case .big: return 15
        }
    }
    
    var image: String {
        switch self {
        case .small: return "small_ball"
        case .medium: return "medium_ball"
        case .big: return "big_ball"
        }
    }
}
