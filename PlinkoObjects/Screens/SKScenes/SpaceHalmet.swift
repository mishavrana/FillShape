import Combine
import Foundation
import SpriteKit
import SwiftUI

class SpaceHalmetGameScene : SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 20,
        .medium : 32,
        .big : 16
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

extension SpaceHalmetGameScene: SKPhysicsContactDelegate {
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
    LevelScreen(levelType: .spaceHalmet)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension SpaceHalmetGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 176
        let height: CGFloat = 250
        path.move(to: CGPoint(x: 0.40449*width, y: 0.996*height))
        path.addCurve(to: CGPoint(x: 0.16542*width, y: 0.45549*height), control1: CGPoint(x: 0.15876*width, y: 0.76831*height), control2: CGPoint(x: 0.14277*width, y: 0.6559*height))
        path.addCurve(to: CGPoint(x: 0.1625*width, y: 0.45154*height), control1: CGPoint(x: 0.16561*width, y: 0.45388*height), control2: CGPoint(x: 0.16449*width, y: 0.45234*height))
        path.addCurve(to: CGPoint(x: 0.00562*width, y: 0.26679*height), control1: CGPoint(x: 0.13986*width, y: 0.4425*height), control2: CGPoint(x: 0.00562*width, y: 0.38399*height))
        path.addCurve(to: CGPoint(x: 0.0831*width, y: 0.00784*height), control1: CGPoint(x: 0.00562*width, y: 0.15591*height), control2: CGPoint(x: 0.06674*width, y: 0.03752*height))
        path.addCurve(to: CGPoint(x: 0.09285*width, y: 0.00728*height), control1: CGPoint(x: 0.08476*width, y: 0.00483*height), control2: CGPoint(x: 0.09041*width, y: 0.00455*height))
        path.addCurve(to: CGPoint(x: 0.34831*width, y: 0.11879*height), control1: CGPoint(x: 0.15562*width, y: 0.07754*height), control2: CGPoint(x: 0.19842*width, y: 0.11423*height))
        path.addCurve(to: CGPoint(x: 0.35423*width, y: 0.0325*height), control1: CGPoint(x: 0.36334*width, y: 0.08319*height), control2: CGPoint(x: 0.36304*width, y: 0.0617*height))
        path.addCurve(to: CGPoint(x: 0.36834*width, y: 0.02597*height), control1: CGPoint(x: 0.35297*width, y: 0.0283*height), control2: CGPoint(x: 0.36318*width, y: 0.02375*height))
        path.addCurve(to: CGPoint(x: 0.5*width, y: 0.04679*height), control1: CGPoint(x: 0.38986*width, y: 0.0352*height), control2: CGPoint(x: 0.43069*width, y: 0.04679*height))
        path.addCurve(to: CGPoint(x: 0.63166*width, y: 0.02597*height), control1: CGPoint(x: 0.56931*width, y: 0.04679*height), control2: CGPoint(x: 0.61014*width, y: 0.0352*height))
        path.addCurve(to: CGPoint(x: 0.64576*width, y: 0.0325*height), control1: CGPoint(x: 0.63682*width, y: 0.02375*height), control2: CGPoint(x: 0.64703*width, y: 0.0283*height))
        path.addCurve(to: CGPoint(x: 0.65169*width, y: 0.11879*height), control1: CGPoint(x: 0.63697*width, y: 0.0617*height), control2: CGPoint(x: 0.63666*width, y: 0.08319*height))
        path.addCurve(to: CGPoint(x: 0.90715*width, y: 0.00728*height), control1: CGPoint(x: 0.80157*width, y: 0.11423*height), control2: CGPoint(x: 0.84438*width, y: 0.07754*height))
        path.addCurve(to: CGPoint(x: 0.9169*width, y: 0.00784*height), control1: CGPoint(x: 0.90958*width, y: 0.00455*height), control2: CGPoint(x: 0.91525*width, y: 0.00483*height))
        path.addCurve(to: CGPoint(x: 0.99438*width, y: 0.26679*height), control1: CGPoint(x: 0.93326*width, y: 0.03752*height), control2: CGPoint(x: 0.99438*width, y: 0.15591*height))
        path.addCurve(to: CGPoint(x: 0.83749*width, y: 0.45154*height), control1: CGPoint(x: 0.99438*width, y: 0.38399*height), control2: CGPoint(x: 0.86015*width, y: 0.4425*height))
        path.addCurve(to: CGPoint(x: 0.83458*width, y: 0.45549*height), control1: CGPoint(x: 0.83551*width, y: 0.45234*height), control2: CGPoint(x: 0.83439*width, y: 0.45388*height))
        path.addCurve(to: CGPoint(x: 0.5927*width, y: 0.996*height), control1: CGPoint(x: 0.85721*width, y: 0.6559*height), control2: CGPoint(x: 0.83843*width, y: 0.76831*height))
        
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





