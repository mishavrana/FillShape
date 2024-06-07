import Combine
import Foundation
import SpriteKit

protocol LevelFactoryProtocol {
    func createLevelFor(_ levelType: LevelType) -> ObjectPlincoGameProtocol
}

class LevelFactory: LevelFactoryProtocol {
    
    /// The idea is to return a proper SKScene based on the level type `LevelType`
    func createLevelFor(_ levelType: LevelType) -> ObjectPlincoGameProtocol {
        switch levelType {
        case .box:
            return SmallBoxGameScene()
        case .bigBox:
            return BigBoxGameScene()
        case .glassBottle:
            return GlassBottleGameScene()
        case .flowerPot:
            return FlowerPotGameScene()
        case .vase:
            return VasePotGameScene()
        case .shoe:
            return ShoeGameScene()
        case .swimmingGoggoles:
            return SwimmilgGogglesGameScene()
        case .hourGlass:
            return HourGlassGameScene()
        case .guitar:
            return GuitarGameScene()
        case .spaceHalmet:
            return SpaceHalmetGameScene()
        }
    }
}

