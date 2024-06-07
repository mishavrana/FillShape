import Combine
import Foundation
import SpriteKit
import SwiftUI

class GuitarGameScene : SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 30,
        .medium : 27,
        .big : 5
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
        addBalls(xOffset: 5)
        
        self.physicsWorld.contactDelegate = self
    }
}

// MARK: - SKPhysicsContactDelegate

extension GuitarGameScene: SKPhysicsContactDelegate {
    func didBegin(_ contact: SKPhysicsContact) {
        if !isMonitoringMovement { monitorBallVelocity() }
        if !isMonitoringMovement { monitorBallVelocity() }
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
                self.checkBallOutOfShape(ballsThatCanRemain: [.big])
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
    LevelScreen(levelType: .guitar)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension GuitarGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 100
        let height: CGFloat = 294
        
        path.move(to: CGPoint(x: 0.48039*width, y: 0.99324*height))
        path.addCurve(to: CGPoint(x: 0.40137*width, y: 0.99155*height), control1: CGPoint(x: 0.48039*width, y: 0.99324*height), control2: CGPoint(x: 0.41127*width, y: 1.00338*height))
        path.addCurve(to: CGPoint(x: 0.433*width, y: 0.97973*height), control1: CGPoint(x: 0.39146*width, y: 0.97973*height), control2: CGPoint(x: 0.433*width, y: 0.97973*height))
        path.addLine(to: CGPoint(x: 0.42668*width, y: 0.97128*height))
        path.addCurve(to: CGPoint(x: 0.38156*width, y: 0.96791*height), control1: CGPoint(x: 0.42668*width, y: 0.97128*height), control2: CGPoint(x: 0.39354*width, y: 0.97804*height))
        path.addCurve(to: CGPoint(x: 0.41405*width, y: 0.95439*height), control1: CGPoint(x: 0.36959*width, y: 0.95777*height), control2: CGPoint(x: 0.41405*width, y: 0.95439*height))
        path.addLine(to: CGPoint(x: 0.40773*width, y: 0.94595*height))
        path.addCurve(to: CGPoint(x: 0.36175*width, y: 0.94257*height), control1: CGPoint(x: 0.40773*width, y: 0.94595*height), control2: CGPoint(x: 0.37166*width, y: 0.9527*height))
        path.addCurve(to: CGPoint(x: 0.39641*width, y: 0.93081*height), control1: CGPoint(x: 0.35185*width, y: 0.93243*height), control2: CGPoint(x: 0.39641*width, y: 0.93081*height))
        path.addLine(to: CGPoint(x: 0.39005*width, y: 0.9223*height))
        path.addCurve(to: CGPoint(x: 0.34195*width, y: 0.91723*height), control1: CGPoint(x: 0.39005*width, y: 0.9223*height), control2: CGPoint(x: 0.3469*width, y: 0.92905*height))
        path.addCurve(to: CGPoint(x: 0.37868*width, y: 0.90709*height), control1: CGPoint(x: 0.337*width, y: 0.90541*height), control2: CGPoint(x: 0.37868*width, y: 0.90709*height))
        path.addLine(to: CGPoint(x: 0.37236*width, y: 0.89865*height))
        path.addCurve(to: CGPoint(x: 0.32214*width, y: 0.89358*height), control1: CGPoint(x: 0.37236*width, y: 0.89865*height), control2: CGPoint(x: 0.33205*width, y: 0.90541*height))
        path.addCurve(to: CGPoint(x: 0.35973*width, y: 0.88176*height), control1: CGPoint(x: 0.31224*width, y: 0.88176*height), control2: CGPoint(x: 0.35973*width, y: 0.88176*height))
        path.addLine(to: CGPoint(x: 0.35342*width, y: 0.87331*height))
        path.addCurve(to: CGPoint(x: 0.31224*width, y: 0.86993*height), control1: CGPoint(x: 0.35342*width, y: 0.87331*height), control2: CGPoint(x: 0.31719*width, y: 0.88176*height))
        path.addCurve(to: CGPoint(x: 0.34521*width, y: 0.86233*height), control1: CGPoint(x: 0.30729*width, y: 0.85811*height), control2: CGPoint(x: 0.34521*width, y: 0.86233*height))
        path.addLine(to: CGPoint(x: 0.34106*width, y: 0.85678*height))
        path.addCurve(to: CGPoint(x: 0.34134*width, y: 0.84595*height), control1: CGPoint(x: 0.3384*width, y: 0.85323*height), control2: CGPoint(x: 0.33862*width, y: 0.8495*height))
        path.addCurve(to: CGPoint(x: 0.35294*width, y: 0.82432*height), control1: CGPoint(x: 0.34606*width, y: 0.83979*height), control2: CGPoint(x: 0.35294*width, y: 0.82987*height))
        path.addCurve(to: CGPoint(x: 0.34824*width, y: 0.41732*height), control1: CGPoint(x: 0.35294*width, y: 0.81588*height), control2: CGPoint(x: 0.34824*width, y: 0.41732*height))
        path.addLine(to: CGPoint(x: 0.34824*width, y: 0.41732*height))
        path.addCurve(to: CGPoint(x: 0.32983*width, y: 0.41059*height), control1: CGPoint(x: 0.33865*width, y: 0.41732*height), control2: CGPoint(x: 0.33166*width, y: 0.41383*height))
        path.addCurve(to: CGPoint(x: 0.27263*width, y: 0.40034*height), control1: CGPoint(x: 0.32714*width, y: 0.40585*height), control2: CGPoint(x: 0.31492*width, y: 0.40034*height))
        path.addCurve(to: CGPoint(x: 0.17815*width, y: 0.46791*height), control1: CGPoint(x: 0.19836*width, y: 0.40034*height), control2: CGPoint(x: 0.25738*width, y: 0.46453*height))
        path.addCurve(to: CGPoint(x: 0.06427*width, y: 0.40034*height), control1: CGPoint(x: 0.09893*width, y: 0.47128*height), control2: CGPoint(x: 0.06427*width, y: 0.45946*height))
        path.addCurve(to: CGPoint(x: 0.1534*width, y: 0.27196*height), control1: CGPoint(x: 0.06427*width, y: 0.34122*height), control2: CGPoint(x: 0.1534*width, y: 0.32939*height))
        path.addCurve(to: CGPoint(x: 0.0098*width, y: 0.10304*height), control1: CGPoint(x: 0.1534*width, y: 0.21453*height), control2: CGPoint(x: 0.0098*width, y: 0.18243*height))
        path.addCurve(to: CGPoint(x: 0.23349*width, y: 0.01109*height), control1: CGPoint(x: 0.0098*width, y: 0.04938*height), control2: CGPoint(x: 0.14551*width, y: 0.02273*height))
        path.addCurve(to: CGPoint(x: 0.38379*width, y: 0.00338*height), control1: CGPoint(x: 0.28123*width, y: 0.00477*height), control2: CGPoint(x: 0.33265*width, y: 0.00338*height))
        path.addLine(to: CGPoint(x: 0.56392*width, y: 0.00338*height))
        path.addCurve(to: CGPoint(x: 0.81724*width, y: 0.02439*height), control1: CGPoint(x: 0.6527*width, y: 0.00338*height), control2: CGPoint(x: 0.74292*width, y: 0.00766*height))
        path.addCurve(to: CGPoint(x: 0.9902*width, y: 0.11655*height), control1: CGPoint(x: 0.89804*width, y: 0.04259*height), control2: CGPoint(x: 0.9902*width, y: 0.07291*height))
        path.addCurve(to: CGPoint(x: 0.8466*width, y: 0.25507*height), control1: CGPoint(x: 0.9902*width, y: 0.19426*height), control2: CGPoint(x: 0.8466*width, y: 0.20439*height))
        path.addCurve(to: CGPoint(x: 0.92088*width, y: 0.35135*height), control1: CGPoint(x: 0.8466*width, y: 0.30574*height), control2: CGPoint(x: 0.92088*width, y: 0.33108*height))
        path.addCurve(to: CGPoint(x: 0.83175*width, y: 0.41554*height), control1: CGPoint(x: 0.92088*width, y: 0.37162*height), control2: CGPoint(x: 0.90602*width, y: 0.41554*height))
        path.addCurve(to: CGPoint(x: 0.71747*width, y: 0.35473*height), control1: CGPoint(x: 0.75748*width, y: 0.41554*height), control2: CGPoint(x: 0.8363*width, y: 0.35311*height))
        path.addCurve(to: CGPoint(x: 0.64319*width, y: 0.41069*height), control1: CGPoint(x: 0.62313*width, y: 0.35602*height), control2: CGPoint(x: 0.6345*width, y: 0.39477*height))
        path.addCurve(to: CGPoint(x: 0.62745*width, y: 0.41732*height), control1: CGPoint(x: 0.64505*width, y: 0.41409*height), control2: CGPoint(x: 0.63749*width, y: 0.41737*height))
        path.addLine(to: CGPoint(x: 0.62745*width, y: 0.41732*height))
        path.addLine(to: CGPoint(x: 0.62255*width, y: 0.82095*height))
        path.addCurve(to: CGPoint(x: 0.67213*width, y: 0.87786*height), control1: CGPoint(x: 0.62255*width, y: 0.84119*height), control2: CGPoint(x: 0.61615*width, y: 0.86209*height))
        path.addCurve(to: CGPoint(x: 0.68942*width, y: 0.88837*height), control1: CGPoint(x: 0.68154*width, y: 0.88051*height), control2: CGPoint(x: 0.68837*width, y: 0.8842*height))
        path.addLine(to: CGPoint(x: 0.71569*width, y: 0.99324*height))
        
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




