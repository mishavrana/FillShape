import Combine
import Foundation
import SpriteKit
import SwiftUI

class VasePotGameScene: SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 22,
        .medium : 24,
        .big : 21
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

extension VasePotGameScene: SKPhysicsContactDelegate {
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
    LevelScreen(levelType: .vase)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension VasePotGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 150
        let height: CGFloat = 300
        
        path.move(to: CGPoint(x: 0.27431*width, y: 0.99669*height))
        path.addLine(to: CGPoint(x: 0.27431*width, y: 0.99669*height))
        path.addCurve(to: CGPoint(x: 0.25*width, y: 0.9851*height), control1: CGPoint(x: 0.26088*width, y: 0.99669*height), control2: CGPoint(x: 0.25*width, y: 0.9915*height))
        path.addLine(to: CGPoint(x: 0.25*width, y: 0.9851*height))
        path.addCurve(to: CGPoint(x: 0.27431*width, y: 0.97351*height), control1: CGPoint(x: 0.25*width, y: 0.9787*height), control2: CGPoint(x: 0.26088*width, y: 0.97351*height))
        path.addLine(to: CGPoint(x: 0.29544*width, y: 0.97351*height))
        path.addCurve(to: CGPoint(x: 0.29971*width, y: 0.97209*height), control1: CGPoint(x: 0.29735*width, y: 0.97351*height), control2: CGPoint(x: 0.29905*width, y: 0.97294*height))
        path.addLine(to: CGPoint(x: 0.31595*width, y: 0.95107*height))
        path.addCurve(to: CGPoint(x: 0.29838*width, y: 0.74778*height), control1: CGPoint(x: 0.36708*width, y: 0.88489*height), control2: CGPoint(x: 0.36076*width, y: 0.81173*height))
        path.addLine(to: CGPoint(x: 0.25553*width, y: 0.70385*height))
        path.addCurve(to: CGPoint(x: 0.01542*width, y: 0.25831*height), control1: CGPoint(x: 0.11876*width, y: 0.56363*height), control2: CGPoint(x: 0.03736*width, y: 0.4126*height))
        path.addLine(to: CGPoint(x: 0.0053*width, y: 0.18714*height))
        path.addCurve(to: CGPoint(x: 0.36559*width, y: 0.00331*height), control1: CGPoint(x: -0.00884*width, y: 0.08769*height), control2: CGPoint(x: 0.15654*width, y: 0.00331*height))
        path.addLine(to: CGPoint(x: 0.63441*width, y: 0.00331*height))
        path.addCurve(to: CGPoint(x: 0.99469*width, y: 0.18714*height), control1: CGPoint(x: 0.84346*width, y: 0.00331*height), control2: CGPoint(x: 1.00883*width, y: 0.08769*height))
        path.addLine(to: CGPoint(x: 0.98458*width, y: 0.25831*height))
        path.addCurve(to: CGPoint(x: 0.74447*width, y: 0.70385*height), control1: CGPoint(x: 0.96264*width, y: 0.4126*height), control2: CGPoint(x: 0.88124*width, y: 0.56363*height))
        path.addLine(to: CGPoint(x: 0.70162*width, y: 0.74778*height))
        path.addCurve(to: CGPoint(x: 0.68405*width, y: 0.95107*height), control1: CGPoint(x: 0.63924*width, y: 0.81173*height), control2: CGPoint(x: 0.63292*width, y: 0.88489*height))
        path.addLine(to: CGPoint(x: 0.70029*width, y: 0.97209*height))
        path.addCurve(to: CGPoint(x: 0.70456*width, y: 0.97351*height), control1: CGPoint(x: 0.70095*width, y: 0.97294*height), control2: CGPoint(x: 0.70265*width, y: 0.97351*height))
        path.addLine(to: CGPoint(x: 0.72569*width, y: 0.97351*height))
        path.addCurve(to: CGPoint(x: 0.75*width, y: 0.9851*height), control1: CGPoint(x: 0.73912*width, y: 0.97351*height), control2: CGPoint(x: 0.75*width, y: 0.9787*height))
        path.addLine(to: CGPoint(x: 0.75*width, y: 0.9851*height))
        path.addCurve(to: CGPoint(x: 0.72569*width, y: 0.99669*height), control1: CGPoint(x: 0.75*width, y: 0.9915*height), control2: CGPoint(x: 0.73912*width, y: 0.99669*height))
        path.addLine(to: CGPoint(x: 0.72222*width, y: 0.99669*height))
        
        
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


