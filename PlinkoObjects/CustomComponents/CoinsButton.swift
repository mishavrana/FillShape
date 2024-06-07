import SwiftUI

struct CoinsButton: View {
    @AppStorage("coinsEarned") private var coinsEarned = UserDefaults.pointsEarned
    
    var body: some View {
        HStack(spacing: 4) {
            Image(.coins)
            Text(String(coinsEarned))
                .font(.nicoMoji(.regular, size: 20))
                .foregroundStyle(.white)
        }
        .padding(.horizontal, 12)
        .frame(height: 48)
        .fixedSize()
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(LinearGradient.buttonGradient)
                .shadow(color: .darkBrown, radius: 0, y: 4)
        }
    }
}

#Preview {
    CoinsButton()
}
