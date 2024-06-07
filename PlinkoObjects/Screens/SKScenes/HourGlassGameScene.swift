import Combine
import Foundation
import SpriteKit
import SwiftUI

class HourGlassGameScene : SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 20,
        .medium : 20,
        .big : 18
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

extension HourGlassGameScene: SKPhysicsContactDelegate {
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
    LevelScreen(levelType: .hourGlass)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension HourGlassGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 150
        let height: CGFloat = 250
        
        path.move(to: CGPoint(x: 0.97039*width, y: 0.99603*height))
        path.addLine(to: CGPoint(x: 0.98026*width, y: 0.99603*height))
        path.addCurve(to: CGPoint(x: 0.99342*width, y: 0.9881*height), control1: CGPoint(x: 0.98753*width, y: 0.99603*height), control2: CGPoint(x: 0.99342*width, y: 0.99248*height))
        path.addLine(to: CGPoint(x: 0.99342*width, y: 0.97222*height))
        path.addCurve(to: CGPoint(x: 0.98026*width, y: 0.96429*height), control1: CGPoint(x: 0.99342*width, y: 0.96784*height), control2: CGPoint(x: 0.98753*width, y: 0.96429*height))
        path.addLine(to: CGPoint(x: 0.97368*width, y: 0.96429*height))
        path.addCurve(to: CGPoint(x: 0.96047*width, y: 0.95617*height), control1: CGPoint(x: 0.96641*width, y: 0.96429*height), control2: CGPoint(x: 0.96053*width, y: 0.96056*height))
        path.addCurve(to: CGPoint(x: 0.60526*width, y: 0.5*height), control1: CGPoint(x: 0.9556*width, y: 0.57289*height), control2: CGPoint(x: 0.60526*width, y: 0.53546*height))
        path.addCurve(to: CGPoint(x: 0.96047*width, y: 0.04383*height), control1: CGPoint(x: 0.60526*width, y: 0.46454*height), control2: CGPoint(x: 0.9556*width, y: 0.42711*height))
        path.addCurve(to: CGPoint(x: 0.97368*width, y: 0.03571*height), control1: CGPoint(x: 0.96053*width, y: 0.03944*height), control2: CGPoint(x: 0.96641*width, y: 0.03571*height))
        path.addLine(to: CGPoint(x: 0.98026*width, y: 0.03571*height))
        path.addCurve(to: CGPoint(x: 0.99342*width, y: 0.02778*height), control1: CGPoint(x: 0.98753*width, y: 0.03571*height), control2: CGPoint(x: 0.99342*width, y: 0.03216*height))
        path.addLine(to: CGPoint(x: 0.99342*width, y: 0.0119*height))
        path.addCurve(to: CGPoint(x: 0.98026*width, y: 0.00397*height), control1: CGPoint(x: 0.99342*width, y: 0.00752*height), control2: CGPoint(x: 0.98753*width, y: 0.00397*height))
        path.addLine(to: CGPoint(x: 0.01974*width, y: 0.00397*height))
        path.addCurve(to: CGPoint(x: 0.00658*width, y: 0.0119*height), control1: CGPoint(x: 0.01247*width, y: 0.00397*height), control2: CGPoint(x: 0.00658*width, y: 0.00752*height))
        path.addLine(to: CGPoint(x: 0.00658*width, y: 0.02778*height))
        path.addCurve(to: CGPoint(x: 0.01974*width, y: 0.03571*height), control1: CGPoint(x: 0.00658*width, y: 0.03216*height), control2: CGPoint(x: 0.01247*width, y: 0.03571*height))
        path.addLine(to: CGPoint(x: 0.02632*width, y: 0.03571*height))
        path.addCurve(to: CGPoint(x: 0.03953*width, y: 0.04383*height), control1: CGPoint(x: 0.03358*width, y: 0.03571*height), control2: CGPoint(x: 0.03947*width, y: 0.03944*height))
        path.addCurve(to: CGPoint(x: 0.39474*width, y: 0.5*height), control1: CGPoint(x: 0.0444*width, y: 0.42711*height), control2: CGPoint(x: 0.39474*width, y: 0.46454*height))
        path.addCurve(to: CGPoint(x: 0.03953*width, y: 0.95617*height), control1: CGPoint(x: 0.39474*width, y: 0.53546*height), control2: CGPoint(x: 0.0444*width, y: 0.57289*height))
        path.addCurve(to: CGPoint(x: 0.02632*width, y: 0.96429*height), control1: CGPoint(x: 0.03947*width, y: 0.96056*height), control2: CGPoint(x: 0.03358*width, y: 0.96429*height))
        path.addLine(to: CGPoint(x: 0.01974*width, y: 0.96429*height))
        path.addCurve(to: CGPoint(x: 0.00658*width, y: 0.97222*height), control1: CGPoint(x: 0.01247*width, y: 0.96429*height), control2: CGPoint(x: 0.00658*width, y: 0.96784*height))
        path.addLine(to: CGPoint(x: 0.00658*width, y: 0.9881*height))
        path.addCurve(to: CGPoint(x: 0.01974*width, y: 0.99603*height), control1: CGPoint(x: 0.00658*width, y: 0.99248*height), control2: CGPoint(x: 0.01247*width, y: 0.99603*height))
        path.addLine(to: CGPoint(x: 0.02961*width, y: 0.99603*height))
        
        // Create the shape node
        let bottle = SKShapeNode(path: path)
        bottle.fillColor = UIColor.white.withAlphaComponent(0.08)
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



