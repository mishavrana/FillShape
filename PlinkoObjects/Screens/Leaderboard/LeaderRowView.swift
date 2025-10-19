import SwiftUI

struct LeaderRow: View {
    var leader: Leader
    var index: Int
    var userId = UserDefaults.playerId
    var isLeader: Bool { (0...2).contains(index) }
    var isMe: Bool { leader.id == userId }
    
    var body: some View {
        HStack {
            HStack(spacing: 8) {
                if isLeader {
                    leaderRow(for: leader)
                } else {
                    basicLeader(for: leader)
                }
            }
            
            Spacer()
            
            HStack(spacing: 4) {
                Text(String(leader.score))
                    .font(.nicoMoji(size: 16))
                    .foregroundStyle(
                        isLeader ? .white :
                            leader.id == userId ? .black : .white
                    )
                Image(.coins)
            }
        }
        .padding(.vertical, 2)
        .padding(.horizontal, 8)
        .frame(maxWidth: .infinity)
        .background {
            Group {
                if leader.id == userId {
                    LinearGradient(
                        colors: [Color(hex: "#FFC533"), Color(hex: "#BF7505")],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .shadow(color: .black.opacity(0.8), radius: 2, y: 2)
                } else {
                    Color.white.opacity(0.08)
                        .overlay {
                            Color.white
                                .shadow(color: .black.opacity(0.8), radius: 2, y: 2)
                                .blendMode(.darken)
                        }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }
    
    @ViewBuilder
    func leaderRow(for leader: Leader) -> some View {
        Text("\(index + 1)")
            .font(.nicoMoji(size: 28))
            .foregroundStyle(.yellow)
        
        Image(.personLeader)
        
        Text(leader.name)
            .font(.inter(size: 16))
            .foregroundStyle(.white)
    }
    
    @ViewBuilder
    func basicLeader(for leader: Leader) -> some View {
        Text("\(index + 1)")
            .font(.inter(.light, size: 14))
            .foregroundStyle(isMe ? .black : .white)
        
        Image(isMe ? .personLeaderMe : .personLeader)
        
        Text(leader.name)
            .font(.inter(size: 16))
            .foregroundStyle(.white)
    }
}

#Preview {
    LeaderRow(leader: Leader(id: UUID().uuidString, name: "Some Name", score: 200), index: 0)
        .padding(.horizontal)
        .backgroundImage(image: .backgroundDark)
}
