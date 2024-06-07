import Combine
import Foundation
import SpriteKit
import SwiftUI

class FlowerPotGameScene: SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 20,
        .medium : 13,
        .big : 8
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

extension FlowerPotGameScene: SKPhysicsContactDelegate {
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
    LevelScreen(levelType: .flowerPot)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension FlowerPotGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 122
        let height: CGFloat = 151
        
        path.move(to: CGPoint(x: 0.85149*width, y: 0.99505*height))
        path.addLine(to: CGPoint(x: 0.85149*width, y: 0.99505*height))
        path.addCurve(to: CGPoint(x: 0.90099*width, y: 0.94554*height), control1: CGPoint(x: 0.87883*width, y: 0.99505*height), control2: CGPoint(x: 0.90099*width, y: 0.97289*height))
        path.addLine(to: CGPoint(x: 0.90099*width, y: 0.88871*height))
        path.addCurve(to: CGPoint(x: 0.87367*width, y: 0.86139*height), control1: CGPoint(x: 0.90099*width, y: 0.87362*height), control2: CGPoint(x: 0.88876*width, y: 0.86139*height))
        path.addLine(to: CGPoint(x: 0.87367*width, y: 0.86139*height))
        path.addCurve(to: CGPoint(x: 0.87164*width, y: 0.85638*height), control1: CGPoint(x: 0.87114*width, y: 0.86139*height), control2: CGPoint(x: 0.86985*width, y: 0.85816*height))
        path.addCurve(to: CGPoint(x: 0.99505*width, y: 0.52475*height), control1: CGPoint(x: 0.89591*width, y: 0.83243*height), control2: CGPoint(x: 0.99505*width, y: 0.72244*height))
        path.addCurve(to: CGPoint(x: 0.69608*width, y: 0.08685*height), control1: CGPoint(x: 0.99505*width, y: 0.2491*height), control2: CGPoint(x: 0.73716*width, y: 0.10764*height))
        path.addCurve(to: CGPoint(x: 0.69059*width, y: 0.07783*height), control1: CGPoint(x: 0.69264*width, y: 0.08511*height), control2: CGPoint(x: 0.69059*width, y: 0.08169*height))
        path.addLine(to: CGPoint(x: 0.69059*width, y: 0.06436*height))
        path.addCurve(to: CGPoint(x: 0.63119*width, y: 0.00495*height), control1: CGPoint(x: 0.69059*width, y: 0.03155*height), control2: CGPoint(x: 0.664*width, y: 0.00495*height))
        path.addLine(to: CGPoint(x: 0.36881*width, y: 0.00495*height))
        path.addCurve(to: CGPoint(x: 0.30941*width, y: 0.06436*height), control1: CGPoint(x: 0.336*width, y: 0.00495*height), control2: CGPoint(x: 0.30941*width, y: 0.03155*height))
        path.addLine(to: CGPoint(x: 0.30941*width, y: 0.07783*height))
        path.addCurve(to: CGPoint(x: 0.30392*width, y: 0.08685*height), control1: CGPoint(x: 0.30941*width, y: 0.08169*height), control2: CGPoint(x: 0.30736*width, y: 0.08511*height))
        path.addCurve(to: CGPoint(x: 0.00495*width, y: 0.52475*height), control1: CGPoint(x: 0.26284*width, y: 0.10764*height), control2: CGPoint(x: 0.00495*width, y: 0.2491*height))
        path.addCurve(to: CGPoint(x: 0.12835*width, y: 0.85638*height), control1: CGPoint(x: 0.00495*width, y: 0.72244*height), control2: CGPoint(x: 0.10409*width, y: 0.83243*height))
        path.addCurve(to: CGPoint(x: 0.12633*width, y: 0.86139*height), control1: CGPoint(x: 0.13015*width, y: 0.85816*height), control2: CGPoint(x: 0.12886*width, y: 0.86139*height))
        path.addLine(to: CGPoint(x: 0.12633*width, y: 0.86139*height))
        path.addCurve(to: CGPoint(x: 0.09901*width, y: 0.88871*height), control1: CGPoint(x: 0.11124*width, y: 0.86139*height), control2: CGPoint(x: 0.09901*width, y: 0.87362*height))
        path.addLine(to: CGPoint(x: 0.09901*width, y: 0.94554*height))
        path.addCurve(to: CGPoint(x: 0.14851*width, y: 0.99505*height), control1: CGPoint(x: 0.09901*width, y: 0.97289*height), control2: CGPoint(x: 0.12117*width, y: 0.99505*height))
        path.addLine(to: CGPoint(x: 0.14851*width, y: 0.99505*height))
        
        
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

