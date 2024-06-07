import Foundation
import Combine
import SpriteKit
import SwiftUI

class LevelViewModel: ObservableObject {
    @Published var levelType: LevelType
    @Published var gameScene: ObjectPlincoGameProtocol?
    
    var subsctiptions = Set<AnyCancellable>()
    
    var nextLevel: LevelType? {
        let allLevels = LevelType.allCases
        let currentLevelIndex = allLevels.firstIndex(where: { $0 == levelType })
        
        guard let currentLevelIndex else { return nil }
        
        let nextLevelIndex = currentLevelIndex + 1
        return allLevels[safe: nextLevelIndex]
    }
    
    let levelFactory: LevelFactoryProtocol
    let gameStateNotifier = PassthroughSubject<GameState, Never>()
    let gameNetworkManager: GameNetworkManagerProtocol
    
    init(levelType: LevelType) {
        self.levelType = levelType
        self.levelFactory = LevelFactory()
        self.gameNetworkManager = GameNetworkManager()
        
        gameStateNotifier.sink { [weak self] gameState in
            if gameState == .win {
                self?.updatePlayerScore()
                self?.updateOpenLevels()
            }
        }.store(in: &subsctiptions)
    }
    
    func createLevelScene() -> ObjectPlincoGameProtocol {
        levelFactory.createLevelFor(levelType)
    }
    
    func restartLevel() {
        self.levelType = levelType
    }
    
    func nextLevel(onLevelIsLast: @escaping () -> ()) {
       
        
        if let nextLevel {
            self.levelType = nextLevel
        } else {
            onLevelIsLast()
        }
    }
    
    private func updatePlayerScore() {
        Task {
            do {
                UserDefaults.pointsEarned += 500
                if let playerId = UserDefaults.playerId {
                    let _ = try await gameNetworkManager.updatePlayer(
                        id: playerId,
                        name: nil,
                        score: "\(UserDefaults.pointsEarned)",
                        imageURL: nil
                    )
                }
            } catch {
                print("ERROR WHILE UPDATING SCORE: \(error)")
            }
        }
    }
    
    private func updateOpenLevels() {
        if let nextLevel = nextLevel {
            if !UserDefaults.openLevels.contains(levelType) {
                UserDefaults.openLevels.append(levelType)
            }
            if !UserDefaults.openLevels.contains(nextLevel) {
                UserDefaults.openLevels.append(nextLevel)
            }
        }
    }
}
