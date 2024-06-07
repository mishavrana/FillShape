import SwiftUI
import _SpriteKit_SwiftUI

struct LevelsScreen: View {
    @Environment(\.dismiss) private var dismiss
   
    @StateObject private var levelsViewModel = LevelsViewModel()
    
    @State private var isShowingLevel = false
    @State private var levelIsShowing = LevelType.box
    
    var levels: [AnyView] {
        levelsViewModel.levels.map { level in
            AnyView (
                LevelCircle(level: level)
                    .onTapGesture {
                        levelIsShowing = level.type
                        isShowingLevel = true
                    }
            )
        }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            navBar
            
            ScrollView {
                VStack(spacing: 40) {
                    currentLevelView
                    
                    VerticalGrid(elementsInRow: 3, spacingVertical: 16, spacingHorizontal: 16, content: levels)
                        .padding(.bottom, 28)
                }
            }
        }
        .padding(.horizontal, 20)
        .backgroundImage(image: .lightBackground)
        .onAppear {
            levelsViewModel.setLevels()
        }
        .hiddenNavigationLink(isActive: $isShowingLevel) {
            LevelScreen(levelType: levelIsShowing)
                .navigationBarBackButtonHidden()
        }
    }
    
    private var currentLevelView: some View {
        Text("\(levelsViewModel.currentLevel.rawValue)\nlevel")
            .font(.nicoMoji(size: 44))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .padding(.vertical, 32)
            .frame(maxWidth: .infinity)
            .background {
                Color.white.opacity(0.08)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay {
                        RoundedRectangle(cornerRadius: 20)
                            .strokeBorder(.white, lineWidth: 2)
                    }
            }
            .overlay {
                Color.white
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(color: .black, radius: 0, y: 4)
                    .blendMode(.darken)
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
    NavigationView {
        LevelsScreen()
    }
}
