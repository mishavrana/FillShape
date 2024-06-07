import SwiftUI

struct WinScreen: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var isShowing: Bool
    
    var nextLevel: () -> () = { }
    
    var body: some View {
        
        VStack(spacing: 40) {
            Image(.winGame)
                .blueShadow()
            
            VStack(spacing: 10) {
                Text("Congratulations")
                    .font(.nicoMoji(size: 28))
                
                Text("You have successfully completed the item and earned:")
                    .font(.inter(size: 16))
            }
            .multilineTextAlignment(.center)
            .foregroundStyle(.customYellow)
            
            HStack(spacing: 4) {
                Image(.coins)
                Text("+500")
                    .font(.nicoMoji(size: 24))
                    .foregroundStyle(.white)
            }
            
            VStack(spacing: 20) {
                Button("Next Level") {
                    withAnimation(.linear(duration: 0.3)) {
                        nextLevel()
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
    WinScreen(isShowing: .constant(true))
}

extension WinScreen {
    func nextLevel(_ nexLevel: @escaping () -> ()) -> WinScreen {
        var new = self
        new.nextLevel = nexLevel
        return new
    }
}
