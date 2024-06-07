import SwiftUI

struct HomeScreen: View {
    @State private var isShowingProfile = false
    
    var body: some View {
        VStack(spacing: 40) {
            navBar
            Spacer()
            menuButtons
        }
        .padding(.bottom, 28)
        .padding(.horizontal, 20)
        .frame(maxHeight: .infinity, alignment: .bottom)
        .backgroundImage(image: .smallStarBackground)
        .ignoresSafeArea(.keyboard)
        .modalViewDim {
            withAnimation(.linear(duration: 0.3)) {
                isShowingProfile = false
            }
        }
        .modalView(isShowingModalView: $isShowingProfile) {
            ProfileScreen(isShowing: $isShowingProfile)
        }
    }
    
    private var menuButtons: some View {
        VStack(spacing: 20) {
            HStack(spacing: 20) {
                NavigationLink("") {
                   InfoScreen()
                        .navigationBarBackButtonHidden()
                }
                .homeButtonStyle(enabledImage: .infoButtonBig, clickedImage: .infoButtonSmall)
                .rotationEffect(.init(degrees: 45))

                
                NavigationLink("") {
                    LevelsScreen()
                        .navigationBarBackButtonHidden()
                }
                .homeButtonStyle(enabledImage: .gameButtonBig, clickedImage: .gameButtonSmall)
                .rotationEffect(.init(degrees: 45))
            }
            
            HStack(spacing: 20) {
                NavigationLink("") {
                    LeaderScreen()
                        .navigationBarBackButtonHidden()
                }
                .homeButtonStyle(enabledImage: .leaderButtonBig, clickedImage: .leaderButtonSmall)
                .rotationEffect(.init(degrees: 45))

                
                NavigationLink("") {
                    BonusScreen()
                        .navigationBarBackButtonHidden()
                }
                .homeButtonStyle(enabledImage: .bonusButtonBig, clickedImage: .bonusButtonSmall)
                .rotationEffect(.init(degrees: 45))
            }
        }
        .rotationEffect(.init(degrees: -45))
        .padding(.bottom, 40)

    }
    
    private var navBar: some View {
        HStack {
            SmallButton(enabledButton: .profileClicked, clickedButton: .profile) {
                withAnimation(.linear(duration: 0.3)) {
                    isShowingProfile = true
                }
            }
            
            Spacer()
            
            CoinsButton()
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    NavigationView {
        HomeScreen()
    }
}
