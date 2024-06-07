import SwiftUI

struct LeaderScreen: View {
    @Environment(\.dismiss) var dismiss
    
    @StateObject private var leaderViewModel = LeaderboardViewModel()
    
    var body: some View {
        VStack(spacing: 10) {
            navBar
            
            ScrollView {
                VStack(spacing: 28) {
                    Text("Rating of the week")
                        .font(.nicoMoji(size: 28))
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                    VStack(spacing: 8) {
                        ForEach(Array(leaderViewModel.sortedLeaders.enumerated()), id: \.0) { index, leader in
                            LeaderRow(leader: leader, index: index)
                        }
                    }
                }
                .padding(.top, 10)
            }
        }
        .padding(.horizontal, 20)
        .frame(maxHeight: .infinity, alignment: .top)
        .backgroundImage(image: .backgroundDark)
        .onAppear {
            leaderViewModel.getLeaders()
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
    LeaderScreen()
}
