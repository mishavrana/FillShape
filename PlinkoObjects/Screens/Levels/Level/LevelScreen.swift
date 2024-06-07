import Combine
import SwiftUI
import _SpriteKit_SwiftUI

struct LevelScreen: View {
    @Environment(\.dismiss) var dismiss 
    
    @StateObject private var levelViewModel: LevelViewModel
    
    @State private var isShowingWinModal = false
    @State private var isShowingLoseModal = false
    
    init(levelType: LevelType) {
        _levelViewModel = StateObject(
            wrappedValue: LevelViewModel(levelType: levelType))
    }
    
    var body: some View {
        ZStack {
            createLevelView()
            
            VStack {
                navBar
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, 20)
        }
        .backgroundImage(image: .backgroundDark)
        .onReceive(levelViewModel.gameStateNotifier) { state in
            withAnimation(.linear(duration: 0.3)) {
                
                if state == .win {
                    isShowingWinModal = true
                } else {
                    isShowingLoseModal = true
                }
            }
        }
        .modalViewDim { }
        .modalView(isShowingModalView: $isShowingWinModal) {
            WinScreen(isShowing: $isShowingWinModal)
                .nextLevel {
                    levelViewModel.nextLevel(onLevelIsLast: dismiss.callAsFunction)
                }
        }
        .modalView(isShowingModalView: $isShowingLoseModal) {
            LoseScreen(isShowing: $isShowingLoseModal)
                .tryAgain {
                    levelViewModel.restartLevel()
                }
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
    
    private func createLevelView() -> some View {
        let scene = levelViewModel.createLevelScene()
        let width = UIScreen.main.bounds.width
        let height = UIScreen.main.bounds.height
        
        scene.gameStateNotifier = levelViewModel.gameStateNotifier
        scene.size = CGSize(width: width, height: height)
        scene.scaleMode = .fill
        scene.backgroundColor = .clear
        
        return SpriteView(scene: scene, options: [.allowsTransparency]).backgroundImage(image: .backgroundDark)
            .id(UUID())
            .transition(.opacity)
    }
}

#Preview {
    LevelScreen(levelType: .box)
        .environmentObject(LevelsViewModel())
}
