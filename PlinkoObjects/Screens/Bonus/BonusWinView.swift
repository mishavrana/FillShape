import SwiftUI

struct BonusWinView: View {
    @Binding var isShowing: Bool
    
    var bonus: BonusType
    
    var body: some View {
        VStack(spacing: 40) {
            Image(.bonusWin)
                .blueShadow()
            
            Text("Congratulations!\nYou Win")
                .font(.nicoMoji(size: 28))
                .foregroundStyle(.customYellow)
                .multilineTextAlignment(.center)
            
            HStack(spacing: 4) {
                Image(.coins)
                Text(bonus.name)
                    .font(.nicoMoji(size: 20))
                    .foregroundStyle(.white)
            }
            
            Button("Ok") {
                withAnimation(.linear(duration: 0.3)) {
                    isShowing = false
                }
            }
            .mainButtonStyle()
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
    BonusWinView(isShowing: .constant(true), bonus: .coins100)
}
