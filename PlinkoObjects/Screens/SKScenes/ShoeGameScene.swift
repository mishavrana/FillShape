import Combine
import Foundation
import SpriteKit
import SwiftUI

class ShoeGameScene : SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 20,
        .medium : 17,
        .big : 2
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
        addBalls(xOffset: -80)
        
        self.physicsWorld.contactDelegate = self
    }
}

// MARK: - SKPhysicsContactDelegate

extension ShoeGameScene: SKPhysicsContactDelegate {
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
    LevelScreen(levelType: .shoe)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension ShoeGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 200
        let height: CGFloat = 150
        
        path.move(to: CGPoint(x: 0.19024*width, y: 0.99342*height))
        path.addCurve(to: CGPoint(x: 0.40491*width, y: 0.75658*height), control1: CGPoint(x: 0.19024*width, y: 0.99342*height), control2: CGPoint(x: 0.30731*width, y: 0.97697*height))
        path.addCurve(to: CGPoint(x: 0.6439*width, y: 0.36513*height), control1: CGPoint(x: 0.46321*width, y: 0.62493*height), control2: CGPoint(x: 0.5756*width, y: 0.4375*height))
        path.addCurve(to: CGPoint(x: 0.85121*width, y: 0.25658*height), control1: CGPoint(x: 0.6892*width, y: 0.31712*height), control2: CGPoint(x: 0.7756*width, y: 0.27961*height))
        path.addCurve(to: CGPoint(x: 0.99512*width, y: 0.12171*height), control1: CGPoint(x: 0.92682*width, y: 0.23355*height), control2: CGPoint(x: 0.99512*width, y: 0.19803*height))
        path.addCurve(to: CGPoint(x: 0.8439*width, y: 0.00658*height), control1: CGPoint(x: 0.99512*width, y: 0.04539*height), control2: CGPoint(x: 0.86992*width, y: 0.00877*height))
        path.addCurve(to: CGPoint(x: 0.58045*width, y: 0.00658*height), control1: CGPoint(x: 0.79919*width, y: 0.00658*height), control2: CGPoint(x: 0.7424*width, y: 0.00658*height))
        path.addCurve(to: CGPoint(x: 0.19759*width, y: 0.54276*height), control1: CGPoint(x: 0.38045*width, y: 0.00658*height), control2: CGPoint(x: 0.27805*width, y: 0.54276*height))
        path.addCurve(to: CGPoint(x: 0.12926*width, y: 0.00658*height), control1: CGPoint(x: 0.13906*width, y: 0.54276*height), control2: CGPoint(x: 0.12926*width, y: 0.1875*height))
        path.addLine(to: CGPoint(x: 0.09024*width, y: 0.00658*height))
        path.addCurve(to: CGPoint(x: 0.06832*width, y: 0.48684*height), control1: CGPoint(x: 0.09024*width, y: 0.19079*height), control2: CGPoint(x: 0.0732*width, y: 0.41776*height))
        path.addCurve(to: CGPoint(x: 0.01951*width, y: 0.73355*height), control1: CGPoint(x: 0.06345*width, y: 0.55592*height), control2: CGPoint(x: 0.03333*width, y: 0.69518*height))
        path.addCurve(to: CGPoint(x: 0.02439*width, y: 0.99342*height), control1: CGPoint(x: 0.01951*width, y: 0.78355*height), control2: CGPoint(x: -0.0122*width, y: 0.93421*height))
        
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


