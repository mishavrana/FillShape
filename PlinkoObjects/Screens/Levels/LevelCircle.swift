import SwiftUI

struct LevelCircle: View {
    var level: Level
    
    var body: some View {
        Group {
            switch level.state {
            case .open:
                isOpenView
            case .active:
                currentView
            case .locked:
                isLockedView
            }
        }
        .frame(width: 100, height: 100)
        .background {
            background()
                .clipShape(Circle())
                .shadow(color: level.state == .locked ? .darkGray : .darkBrown, radius: 0, y: 4)
                .overlay {
                    Circle()
                        .strokeBorder(
                            level.state == .active ?
                                .customYellow : .clear, lineWidth: 10)
                    
                }
        }
    }
    
    var isLockedView: some View {
        VStack {
            Image(.lockClose)
        }
    }
    
    var currentView: some View {
        Image(.lockOpen)
    }
    
    var isOpenView: some View {
        VStack {
            Text("\(level.type.rawValue)")
                .font(.nicoMoji(size: 44))
                .foregroundStyle(.darkBrown)
        }
    }
    
    @ViewBuilder
    func background() -> some View {
        switch level.state {
        case .locked:
            LinearGradient(
                colors: [
                    Color(hex: "#FFFFFF"),
                    Color(hex: "#6C6C6C")
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        default:
            LinearGradient(
                colors: [
                    Color(hex: "#FFC533"),
                    Color(hex: "#BF7505")
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }
}

#Preview {
    LevelCircle(level: Level(type: .bigBox, state: .open))
}
