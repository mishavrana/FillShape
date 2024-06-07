import SwiftUI

struct BonusScreen: View {
    @StateObject private var bonusViewModel = BonusScreenViewModel()
    
    var body: some View {
        Group {
            if bonusViewModel.claimingAwardIsAllowed {
                GetBonusScreen()
            } else {
                BonusTimerScreen()
            }
        }
        .environmentObject(bonusViewModel)
        .onAppear {
            bonusViewModel.checkClaimingAwardIsAllowed()
        }
    }
}

#Preview {
    BonusScreen()
}
