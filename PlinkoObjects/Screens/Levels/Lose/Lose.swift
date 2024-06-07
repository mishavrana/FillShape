import SwiftUI

struct LoseScreen: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var isShowing: Bool
    
    var tryAgain: () -> () = { }
    
    var body: some View {
        VStack(spacing: 40) {
            Image(.loseGame)
                .blueShadow()
            
            Text("The level is not passed! Don't be upset! Try again and make sure you are filling out the item correctly")
                .font(.inter(size: 16))
                .multilineTextAlignment(.center)
                .foregroundStyle(.customYellow)
            
            VStack(spacing: 20) {
                Button("Try Again") {
                    withAnimation(.linear(duration: 0.3)) {
                        tryAgain()
                        isShowing = false
                    }
                }
                .mainButtonStyle()
                
                Button("Go to home") {
                    withAnimation(.linear(duration: 0.3)) {
                        isShowing = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                            dismiss()
                        }
                    }
                }
                .mainButtonStyle()
            }
        }
        .padding(.vertical, 48)
        .padding(.horizontal, 20)
        .frame(maxWidth: 353, alignment: .top)
        .background {
            Image(.modalBackground)
                .resizable()
        }
    }
}

#Preview {
    LoseScreen(isShowing: .constant(true))
}

extension LoseScreen {
    func tryAgain(_ tryAgain: @escaping () -> ()) -> LoseScreen {
        var new = self
        new.tryAgain = tryAgain
        return new
    }
}
