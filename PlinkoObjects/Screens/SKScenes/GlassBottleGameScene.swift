import Combine
import Foundation
import SpriteKit
import SwiftUI

class GlassBottleGameScene: SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 22,
        .medium : 14,
        .big : 10
    ]
    var ballsThatAreNotInGame: [BallType] = []
    var shape: SKShapeNode!
    var smallBallsAmountLabel = SKLabelNode()
    var mediumBallsAmountLabel = SKLabelNode()
    var bigBallsAmountLabel = SKLabelNode()
    var gameStateNotifier: PassthroughSubject<GameState, Never>?
    
    var isMonitoringMovement = false
    var gameIsOver = false
    
    override func didMove(to view: SKView) {
        createControllButtons(dropTheBall: self.dropTheBall(_:))
        createShape()
        createLabel()
        addBalls()
        
        self.physicsWorld.contactDelegate = self
    }
}

// MARK: - SKPhysicsContactDelegate

extension GlassBottleGameScene: SKPhysicsContactDelegate {
    func didBegin(_ contact: SKPhysicsContact) {
        
        if contact.bodyA.categoryBitMask == PhysicsCategory.ball {
            if !isMonitoringMovement { monitorBallVelocity() }
        }
        
        if contact.bodyB.categoryBitMask == PhysicsCategory.ball {
            if !isMonitoringMovement { monitorBallVelocity() }
        }
    }
    
    func monitorBallVelocity() {
        isMonitoringMovement = true
        
        let checkVelocityAction = SKAction.run {
            
            let balls = self.children.filter {
                $0.physicsBody?.categoryBitMask == PhysicsCategory.ball
            }
            
            let ballsThatAreOffTheScreen = balls.filter {
                $0.position.y < self.frame.minY
            }
            
            if !ballsThatAreOffTheScreen.isEmpty {
                guard !self.gameIsOver else { return }
                self.gameStateNotifier?.send(.lose)
                self.gameIsOver = true
                ballsThatAreOffTheScreen.forEach { $0.removeFromParent() }
            }
            
            let tolerance: CGFloat = 0.01
            let lastIsNotMoving = balls.allSatisfy { abs($0.physicsBody?.velocity.dy ?? 0) < tolerance &&
                abs($0.physicsBody?.velocity.dx ?? 0) < tolerance
            }
            
            if lastIsNotMoving {
                self.checkBallOutOfShape()
                self.removeAction(forKey: "checkVelocityAction")
                self.isMonitoringMovement = false
            }
        }
        
        let waitAction = SKAction.wait(forDuration: 0.1)
        let sequence = SKAction.sequence([waitAction, checkVelocityAction])
        let repeatAction = SKAction.repeatForever(sequence)
        
        self.run(repeatAction, withKey: "checkVelocityAction")
    }
}

#Preview {
    LevelScreen(levelType: .glassBottle)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension GlassBottleGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 122
        let height: CGFloat = 151
        
        path.move(to: CGPoint(x: 0.15164 * width, y: height))
        path.addCurve(to: CGPoint(x: 0.12705 * width, y: 0.98344 * height), control1: CGPoint(x: 0.13806 * width, y: height), control2: CGPoint(x: 0.12705 * width, y: 0.99442 * height))
        path.addCurve(to: CGPoint(x: 0.15164 * width, y: 0.96358 * height), control1: CGPoint(x: 0.12705 * width, y: 0.97247 * height), control2: CGPoint(x: 0.13806 * width, y: 0.96358 * height))
        path.addLine(to: CGPoint(x: 0.15574 * width, y: 0.96358 * height))
        path.addCurve(to: CGPoint(x: 0.16393 * width, y: 0.95695 * height), control1: CGPoint(x: 0.16026 * width, y: 0.96358 * height), control2: CGPoint(x: 0.16393 * width, y: 0.96061 * height))
        path.addLine(to: CGPoint(x: 0.16393 * width, y: 0.84034 * height))
        path.addCurve(to: CGPoint(x: 0.16122 * width, y: 0.83541 * height), control1: CGPoint(x: 0.16393 * width, y: 0.83846 * height), control2: CGPoint(x: 0.16295 * width, y: 0.83667 * height))
        path.addLine(to: CGPoint(x: 0.07869 * width, y: 0.7754 * height))
        path.addCurve(to: CGPoint(x: 0, y: 0.63265 * height), control1: CGPoint(x: 0.0286 * width, y: 0.73898 * height), control2: CGPoint(x: 0, y: 0.68709 * height))
        path.addLine(to: CGPoint(x: 0, y: 0.08609 * height))
        path.addCurve(to: CGPoint(x: 0.10656 * width, y: 0), control1: CGPoint(x: 0, y: 0.03855 * height), control2: CGPoint(x: 0.04771 * width, y: 0))
        path.addLine(to: CGPoint(x: 0.89344 * width, y: 0))
        path.addCurve(to: CGPoint(x: width, y: 0.08609 * height), control1: CGPoint(x: 0.9523 * width, y: 0), control2: CGPoint(x: width, y: 0.03855 * height))
        path.addLine(to: CGPoint(x: width, y: 0.63265 * height))
        path.addCurve(to: CGPoint(x: 0.92131 * width, y: 0.7754 * height), control1: CGPoint(x: width, y: 0.68709 * height), control2: CGPoint(x: 0.9714 * width, y: 0.73898 * height))
        path.addLine(to: CGPoint(x: 0.83878 * width, y: 0.83541 * height))
        path.addCurve(to: CGPoint(x: 0.83607 * width, y: 0.84034 * height), control1: CGPoint(x: 0.83705 * width, y: 0.83667 * height), control2: CGPoint(x: 0.83607 * width, y: 0.83846 * height))
        path.addLine(to: CGPoint(x: 0.83607 * width, y: 0.95695 * height))
        path.addCurve(to: CGPoint(x: 0.84426 * width, y: 0.96358 * height), control1: CGPoint(x: 0.83607 * width, y: 0.96061 * height), control2: CGPoint(x: 0.83974 * width, y: 0.96358 * height))
        path.addLine(to: CGPoint(x: 0.84836 * width, y: 0.96358 * height))
        path.addCurve(to: CGPoint(x: 0.87295 * width, y: 0.98344 * height), control1: CGPoint(x: 0.86194 * width, y: 0.96358 * height), control2: CGPoint(x: 0.87295 * width, y: 0.97247 * height))
        path.addCurve(to: CGPoint(x: 0.84836 * width, y: height), control1: CGPoint(x: 0.87295 * width, y: 0.99442 * height), control2: CGPoint(x: 0.86194 * width, y: height))
        
        
        // Create the shape node
        let bottle = SKShapeNode(path: path)
        bottle.fillColor = UIColor.white.withAlphaComponent(0.08)
        //bottle.strokeColor = .white
        //bottle.lineWidth = 2
        bottle.position = CGPoint(
            x: self.frame.midX - bottle.frame.width / 2,
            y: self.frame.midY - bottle.frame.height / 2
        )
        
        // Add physics
        bottle.physicsBody = SKPhysicsBody(edgeChainFrom: path)
        bottle.physicsBody?.isDynamic = false
        bottle.physicsBody?.collisionBitMask = PhysicsCategory.ball
        bottle.physicsBody?.contactTestBitMask = PhysicsCategory.ball
        bottle.physicsBody?.categoryBitMask = PhysicsCategory.box
        
        // Add the shape node to the scene
        self.shape = bottle
        self.addChild(bottle)
    }
}

