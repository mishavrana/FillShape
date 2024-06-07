import Foundation

enum BonusType: Int {
    case coins100
    case coins200
    case coins300
    case coins400
    case coins500
    case coins1000
    
}

extension BonusType: CaseIterable { }

extension BonusType {
    var name: String {
        switch self {
        case .coins100:
            "+100"
        case .coins200:
            "+200"
        case .coins300:
            "+300"
        case .coins400:
            "+400"
        case .coins500:
            "+500"
        case .coins1000:
            "+1000"
        }
        
    }
    
    var degrees: Double {
        switch self {
        case .coins100:
            return 210
        case .coins200:
            return 30
        case .coins300:
            return 90
        case .coins400:
            return 270
        case .coins500:
            return 150
        case .coins1000:
            return 330
        }
    }
    
    
//    var degrees: Double {
//        switch self {
//        case .points0:
//            return 30
//        case .points50:
//            return 90
//        case .points100:
//            return 150
//        case .points200:
//            return 210
//        case .points300:
//            return 270
//        case .points1000:
//            return 330
//        }
//    }
    
}
