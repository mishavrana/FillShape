import Foundation
import SwiftUI

struct MainButtonStyle: ButtonStyle {
    let frameWidth: CGFloat
    
    init(frameWidth: CGFloat = 280) {
        self.frameWidth = frameWidth
    }
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(height: 40)
            .frame(maxWidth: frameWidth)
            .background {
                LinearGradient.buttonGradient
                    .cornerRadius(20)
                    .buttonShadow()
            }
            .foregroundColor(configuration.isPressed ? .darkBrown : .white)
            .font(.nicoMoji(size: 20))
            .contentShape(Rectangle())
    }
}

extension View {
    func mainButtonStyle(width: CGFloat = .infinity) -> some View {
        buttonStyle(MainButtonStyle(frameWidth: width))
    }
}

