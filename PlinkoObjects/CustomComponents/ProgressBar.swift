import SwiftUI

struct ProgressBar: View {
    @State private var barLength: CGFloat = 0
    
    var currentProgress: CGFloat
    var maxProgress: CGFloat
    
    var innerProgressBarLength: CGFloat {
        let ratio = currentProgress / maxProgress
        return max(0, min(barLength * ratio, barLength - 2))
    }
    
    var body: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 20.0)
                .strokeBorder(.customYellow, lineWidth: 1)
                .frame(height: 14.0)
            
            RoundedRectangle(cornerRadius: 20.0)
                .foregroundStyle(
                    LinearGradient.buttonGradient
                )
                .frame(width: innerProgressBarLength, height: 12)
                .padding(.horizontal, 1)
            
        }
        .frame(width: 280)
        .clipShape( RoundedRectangle(cornerRadius: 20))
        .readSize { self.barLength = $0.width }
    }
}

#Preview {
    ProgressBar(currentProgress: 70, maxProgress: 280)
        .frame(width: 280)
}

