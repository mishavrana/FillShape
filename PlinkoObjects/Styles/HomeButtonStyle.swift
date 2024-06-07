import Foundation
import SwiftUI

struct HomeButtonStyle: PrimitiveButtonStyle {
    @GestureState var isPressed = false
    
    var enabledButton: ImageResource
    var clickedButton: ImageResource
    
    func makeBody(configuration: Configuration) -> some View {
        ZStack {
            if isPressed {
                Image(clickedButton)
            } else {
                Image(enabledButton)
            }
            configuration.label
        }
        .frame(width: 100, height: 100)
        .buttonShadow()
        .shadow(color: .black.opacity(0.6), radius: 8, y: 8)
        .gesture(
            DragGesture(minimumDistance: 0)
                .updating($isPressed) { _, pressing, _ in
                    if !pressing { pressing = true }
                }
        )
        .simultaneousGesture(
            TapGesture()
                .onEnded { configuration.trigger() }
        )
    }
}

extension View {
    func homeButtonStyle(enabledImage: ImageResource, clickedImage: ImageResource) -> some View {
        buttonStyle(
            HomeButtonStyle(
                enabledButton: enabledImage,
                clickedButton: clickedImage
            )
        )
    }
}

struct HomeButton: View {
    var enabledButton: ImageResource
    var clickedButton: ImageResource
    
    var action: () -> ()
    
    var body: some View {
        Button(action: {
            action()
        }, label: {
            EmptyView()
        })
        .homeButtonStyle(enabledImage: enabledButton, clickedImage: clickedButton)
    }
}

#Preview {
    HomeButton(enabledButton: .gameButtonBig, clickedButton: .gameButtonSmall) { }
}

