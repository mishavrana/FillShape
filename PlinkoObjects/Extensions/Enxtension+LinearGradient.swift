import SwiftUI

extension LinearGradient {
    static var buttonGradient: LinearGradient {
        LinearGradient.init(
            colors: [Color(hex: "#FFC533"), Color(hex: "#BF7505")],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
