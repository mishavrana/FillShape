import Foundation
import SpriteKit

class LevelsViewModel: ObservableObject {
    @Published var levels: [Level] = []
    
    var currentLevel: LevelType {
        let openLevels = UserDefaults.openLevels
        return openLevels.last ?? .box
    }
    
    func setLevels() {
        let levelTypes = LevelType.allCases
        levels = levelTypes.map { Level(type: $0, state: levelState(for: $0)) }
    }
    
    private func levelState(for level: LevelType) -> LevelState {
        let openLevels = UserDefaults.openLevels
        
        if level == currentLevel {
            return .active
        } else if openLevels.contains(level) {
            return .open
        } else {
            return .locked
        }
    }
}
