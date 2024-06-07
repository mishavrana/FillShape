import SwiftUI

struct LaunchScreen: View {
    @State var currentProgress: CGFloat = 0
    
    var body: some View {
        VStack {
            VStack(spacing: 25) {
                Text("Loading...")
                    .font(.nicoMoji(size: 20))
                    .foregroundStyle(.white)
                ProgressBar(currentProgress: currentProgress, maxProgress: 280)
            }
        }
        .frame(maxHeight: .infinity, alignment: .bottom)
        .ignoresSafeArea()
        .padding(.bottom, 60)
        .backgroundImage(image: .backgroundBigStar)
        .onAppear {
            withAnimation(.linear(duration: 2)) {
                currentProgress = 280
            }
        }
    }
}

#Preview {
    LaunchScreen()
}
