import SwiftUI

struct GetBonusScreen: View {
    @Environment(\.dismiss) private var dismiss
    
    @EnvironmentObject var bonusViewModel: BonusScreenViewModel
    
    @State private var frameHeight: CGFloat = 0
    @State private var isShowingBonusModal = false
    
    var body: some View {
        VStack(spacing: 80) {
            navBar
            
            VStack(spacing: 20) {
                Text("Daily bonus")
                    .font(.nicoMoji(size: 44))
                    .foregroundStyle(.white)
                Text("Spin the wheel to get today's bonus")
                    .font(.inter(size: 16))
                    .foregroundStyle(.white)
            }
            
        }
        .padding(.horizontal, 20)
        .frame(maxHeight: .infinity, alignment: .top)
        .readSize { frameHeight = $0.height }
        .backgroundImage(image: .lightBackground)
        .overlay(alignment: .top) {
            speenWheel
                .offset(y: frameHeight / 2 - 30)
        }
        .modalViewDim {
            withAnimation(.easeInOut(duration: 0.2)) {
                isShowingBonusModal = false
            }
        }
        .modalView(isShowingModalView: $isShowingBonusModal) {
            if let claimedAward = bonusViewModel.claimedAward {
                BonusWinView(isShowing: $isShowingBonusModal, bonus: claimedAward)
                    .onDisappear {
                        bonusViewModel.claimingAwardIsAllowed = false
                    }
            }
        }
        .onChange(of: bonusViewModel.claimedAward) { award in
            if award != nil {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isShowingBonusModal = true
                }
            }
        }
    }
    
    
    var speenWheel: some View {
        Image(.speenWheel)
            .shadow(color: .customPurple, radius: 120)
            .rotationEffect(.init(degrees: bonusViewModel.rotationDegrees))
            .animation(.spring(response: 4, dampingFraction: 1), value: bonusViewModel.rotationDegrees)
            .overlay {
                Image(.wheelHub)
                    .shadow(color: .customPurple, radius: 10)
                    .onTapGesture {
                        bonusViewModel.setRotationDegrees()
                    }
            }
            .overlay(alignment: .top) {
                Image(.pointer)
                    .shadow(color: .black.opacity(0.4), radius: 12, y: 8)
                    .offset(y: -80)
            }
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
    GetBonusScreen()
        .environmentObject(BonusScreenViewModel())
}

