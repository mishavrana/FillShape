import Foundation
import SwiftUI

struct SmallButtonStyle: ButtonStyle {
    var enabledButton: ImageResource
    var clickedButton: ImageResource
    
    func makeBody(configuration: Configuration) -> some View {
        ZStack {
            if configuration.isPressed {
                Image(clickedButton)
                    .resizable()
            } else {
                Image(enabledButton)
                    .resizable()
            }
            configuration.label
        }
        .scaledToFit()
        .frame(width: 44, height: 44)
        .buttonShadow() 
    }
}

extension View {
    func smallButtonStyle(enabledImage: ImageResource, clickedImage: ImageResource) -> some View {
        buttonStyle(
            SmallButtonStyle(
                enabledButton: enabledImage,
                clickedButton: clickedImage
            )
        )
    }
}

struct SmallButton: View {
    var enabledButton: ImageResource
    var clickedButton: ImageResource
    
    var action: () -> ()
    
    var body: some View {
        Button(action: {
            action()
        }, label: {
            EmptyView()
        })
        .smallButtonStyle(enabledImage: enabledButton, clickedImage: clickedButton)
    }
}

#Preview {
    SmallButton(enabledButton: .back, clickedButton: .backClicked) { }
}
