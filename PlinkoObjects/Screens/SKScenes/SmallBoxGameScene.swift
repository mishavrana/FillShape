import Combine
import SpriteKit
import GameplayKit
import SwiftUI

class SmallBoxGameScene: SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 10,
        .medium : 5,
        .big : 6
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

extension SmallBoxGameScene: SKPhysicsContactDelegate {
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
    LevelScreen(levelType: .box)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension SmallBoxGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 100
        let height: CGFloat = 100
        
        path.move(to: CGPoint(x: 0.9902 * width, y: height))
        path.addLine(to: CGPoint(x: 0.9902 * width, y: 0.20792 * height))
        path.addCurve(
            to: CGPoint(x: 0.79412 * width, y: 0.0099 * height),
            control1: CGPoint(x: 0.9902 * width, y: 0.09856 * height),
            control2: CGPoint(x: 0.90241 * width, y: 0.0099 * height)
        )
        path.addLine(to: CGPoint(x: 0.20588 * width, y: 0.0099 * height))
        path.addCurve(
            to: CGPoint(x: 0.0098 * width, y: 0.20792 * height),
            control1: CGPoint(x: 0.09759 * width, y: 0.0099 * height),
            control2: CGPoint(x: 0.0098 * width, y: 0.09856 * height)
        )
        path.addLine(to: CGPoint(x: 0.0098 * width, y: height))
        
        // Create the shape node
        let box = SKShapeNode(path: path)
        box.fillColor = UIColor.white.withAlphaComponent(0.08)
        box.strokeColor = .white
        box.lineWidth = 2
        box.position = CGPoint(
            x: self.frame.midX - box.frame.width / 2,
            y: self.frame.midY - box.frame.height / 2
        )
        
        // Add physics
        box.physicsBody = SKPhysicsBody(edgeChainFrom: path)
        box.physicsBody?.isDynamic = false
        box.physicsBody?.collisionBitMask = PhysicsCategory.ball
        box.physicsBody?.contactTestBitMask = PhysicsCategory.ball
        box.physicsBody?.categoryBitMask = PhysicsCategory.box
        
        // Add the shape node to the scene
        self.shape = box
        self.addChild(box)
    }
}
