import Foundation
import SwiftUI

enum NicoMoji {
    case regular
    
    var value: String {
        switch self {
        case .regular:
            return "NicoMoji-Regular"
        }
    }
}

enum Inter {
    case light, regular
    
    var value: String {
        switch self {
        case .light:
            return "Inter-Light"
        case .regular:
            return "Inter-Regular"
        }
    }
}
    
extension Font {
    static func nicoMoji(_ type: NicoMoji = .regular, size: CGFloat = 16) -> Font {
        return .custom(type.value, size: size)
    }
    
    static func inter(_ type: Inter = .regular, size: CGFloat = 12) -> Font {
        return .custom(type.value, size: size)
    }
}
