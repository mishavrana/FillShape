import Foundation
import SwiftUI

struct BlueShadow: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: Color(hex: "#24BFFE").opacity(0.5), radius: 30)
    }
}

extension View {
    func blueShadow() -> some View {
        modifier(BlueShadow())
    }
}

struct ButtonShadow: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: Color(hex: "#AC3809"), radius: 0, y: 4)
    }
}

extension View {
    func buttonShadow() -> some View {
        modifier(ButtonShadow())
    }
}
