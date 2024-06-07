import SwiftUI

struct BonusTimerScreen: View {
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var bonusViewModel: BonusScreenViewModel
    
    var body: some View {
        VStack(spacing: 80) {
            navBar
            
            VStack(spacing: 20) {
                Text("Daily bonus")
                    .font(.nicoMoji(size: 44))
                    .foregroundStyle(.white)
                Text("The bonus will be available through")
                    .font(.inter(size: 16))
                    .foregroundStyle(.white)
            }
            
            Text(bonusViewModel.timeToClaimBonusLeft)
                .font(.nicoMoji(size: 44))
                .foregroundStyle(.customYellow)
            
        }
        .padding(.horizontal, 20)
        .frame(maxHeight: .infinity, alignment: .top)
        .backgroundImage(image: .lightBackground)
        .onAppear { bonusViewModel.startTimer() }
    }
    
    private var navBar: some View {
        HStack {
            SmallButton(enabledButton: .back, clickedButton: .backClicked) {
                dismiss()
            }
            
            Spacer()
            
            CoinsButton()
        }
        .frame(maxWidth: .infinity)
    }

}

#Preview {
    BonusTimerScreen()
        .environmentObject(BonusScreenViewModel())
}
