import Combine
import Foundation
import SpriteKit
import SwiftUI

class SwimmilgGogglesGameScene : SKScene, ObjectPlincoGameProtocol {
    var ballTypesAndAmount: Dictionary<BallType, Int> = [
        .small : 52,
        .medium : 23,
        .big : 2
    ]
    var ballsThatAreNotInGame: [BallType] = [.big]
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
        addBalls(xOffset: -15)
        
        self.physicsWorld.contactDelegate = self
    }
}

// MARK: - SKPhysicsContactDelegate

extension SwimmilgGogglesGameScene: SKPhysicsContactDelegate {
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
    LevelScreen(levelType: .swimmingGoggoles)
        .environmentObject(LevelsViewModel())
}


// MARK: - UI ELEMENTS

extension SwimmilgGogglesGameScene {
    func createShape() {
        let path = CGMutablePath()
        
        let width: CGFloat = 150
        let height: CGFloat = 250
        
        path.move(to: CGPoint(x: 0.49671*width, y: 0.99603*height))
        path.addCurve(to: CGPoint(x: 0.50658*width, y: 0.95635*height), control1: CGPoint(x: 0.50329*width, y: 0.98214*height), control2: CGPoint(x: 0.49732*width, y: 0.96191*height))
        path.addCurve(to: CGPoint(x: 0.52727*width, y: 0.94387*height), control1: CGPoint(x: 0.51816*width, y: 0.94939*height), control2: CGPoint(x: 0.50556*width, y: 0.94387*height))
        path.addCurve(to: CGPoint(x: 0.57503*width, y: 0.93691*height), control1: CGPoint(x: 0.54898*width, y: 0.94387*height), control2: CGPoint(x: 0.55477*width, y: 0.93952*height))
        path.addCurve(to: CGPoint(x: 0.62858*width, y: 0.92908*height), control1: CGPoint(x: 0.59529*width, y: 0.9343*height), control2: CGPoint(x: 0.59095*width, y: 0.94125*height))
        path.addCurve(to: CGPoint(x: 0.75304*width, y: 0.81344*height), control1: CGPoint(x: 0.6662*width, y: 0.91691*height), control2: CGPoint(x: 0.75014*width, y: 0.84735*height))
        path.addCurve(to: CGPoint(x: 0.71541*width, y: 0.73693*height), control1: CGPoint(x: 0.75593*width, y: 0.77954*height), control2: CGPoint(x: 0.73133*width, y: 0.7578*height))
        path.addCurve(to: CGPoint(x: 0.6445*width, y: 0.64216*height), control1: CGPoint(x: 0.69949*width, y: 0.71606*height), control2: CGPoint(x: 0.65897*width, y: 0.6665*height))
        path.addCurve(to: CGPoint(x: 0.63437*width, y: 0.56825*height), control1: CGPoint(x: 0.63002*width, y: 0.61781*height), control2: CGPoint(x: 0.62568*width, y: 0.58738*height))
        path.addCurve(to: CGPoint(x: 0.73857*width, y: 0.51261*height), control1: CGPoint(x: 0.64305*width, y: 0.54912*height), control2: CGPoint(x: 0.70528*width, y: 0.50826*height))
        path.addCurve(to: CGPoint(x: 0.76607*width, y: 0.5639*height), control1: CGPoint(x: 0.77186*width, y: 0.51696*height), control2: CGPoint(x: 0.75304*width, y: 0.55695*height))
        path.addCurve(to: CGPoint(x: 0.81961*width, y: 0.5639*height), control1: CGPoint(x: 0.77909*width, y: 0.57086*height), control2: CGPoint(x: 0.80514*width, y: 0.5639*height))
        path.addCurve(to: CGPoint(x: 0.85868*width, y: 0.57347*height), control1: CGPoint(x: 0.83409*width, y: 0.5639*height), control2: CGPoint(x: 0.85145*width, y: 0.57608*height))
        path.addCurve(to: CGPoint(x: 0.86158*width, y: 0.55956*height), control1: CGPoint(x: 0.86592*width, y: 0.57086*height), control2: CGPoint(x: 0.85579*width, y: 0.56565*height))
        path.addCurve(to: CGPoint(x: 0.89632*width, y: 0.54652*height), control1: CGPoint(x: 0.86737*width, y: 0.55347*height), control2: CGPoint(x: 0.88908*width, y: 0.54912*height))
        path.addCurve(to: CGPoint(x: 0.91657*width, y: 0.51261*height), control1: CGPoint(x: 0.90355*width, y: 0.54391*height), control2: CGPoint(x: 0.90789*width, y: 0.53521*height))
        path.addCurve(to: CGPoint(x: 0.91657*width, y: 0.47783*height), control1: CGPoint(x: 0.92526*width, y: 0.49*height), control2: CGPoint(x: 0.91223*width, y: 0.48913*height))
        path.addCurve(to: CGPoint(x: 0.94407*width, y: 0.46131*height), control1: CGPoint(x: 0.92091*width, y: 0.46652*height), control2: CGPoint(x: 0.93828*width, y: 0.47609*height))
        path.addCurve(to: CGPoint(x: 0.93394*width, y: 0.42044*height), control1: CGPoint(x: 0.94986*width, y: 0.44653*height), control2: CGPoint(x: 0.91947*width, y: 0.44305*height))
        path.addCurve(to: CGPoint(x: 0.99328*width, y: 0.39697*height), control1: CGPoint(x: 0.94841*width, y: 0.39784*height), control2: CGPoint(x: 0.99038*width, y: 0.41349*height))
        path.addCurve(to: CGPoint(x: 0.95276*width, y: 0.37088*height), control1: CGPoint(x: 0.99617*width, y: 0.38045*height), control2: CGPoint(x: 0.9542*width, y: 0.38567*height))
        path.addCurve(to: CGPoint(x: 0.98025*width, y: 0.35002*height), control1: CGPoint(x: 0.95131*width, y: 0.3561*height), control2: CGPoint(x: 0.9788*width, y: 0.35958*height))
        path.addCurve(to: CGPoint(x: 0.94407*width, y: 0.33524*height), control1: CGPoint(x: 0.9817*width, y: 0.34045*height), control2: CGPoint(x: 0.9571*width, y: 0.33697*height))
        path.addCurve(to: CGPoint(x: 0.91512*width, y: 0.31089*height), control1: CGPoint(x: 0.93105*width, y: 0.3335*height), control2: CGPoint(x: 0.92526*width, y: 0.31872*height))
        path.addCurve(to: CGPoint(x: 0.8775*width, y: 0.30567*height), control1: CGPoint(x: 0.905*width, y: 0.30307*height), control2: CGPoint(x: 0.88618*width, y: 0.31089*height))
        path.addCurve(to: CGPoint(x: 0.86882*width, y: 0.28742*height), control1: CGPoint(x: 0.86882*width, y: 0.30046*height), control2: CGPoint(x: 0.87605*width, y: 0.29611*height))
        path.addCurve(to: CGPoint(x: 0.83843*width, y: 0.27698*height), control1: CGPoint(x: 0.86303*width, y: 0.28046*height), control2: CGPoint(x: 0.84614*width, y: 0.27756*height))
        path.addCurve(to: CGPoint(x: 0.77764*width, y: 0.30567*height), control1: CGPoint(x: 0.8199*width, y: 0.27629*height), control2: CGPoint(x: 0.78632*width, y: 0.30654*height))
        path.addCurve(to: CGPoint(x: 0.75738*width, y: 0.25959*height), control1: CGPoint(x: 0.76896*width, y: 0.3048*height), control2: CGPoint(x: 0.76607*width, y: 0.27437*height))
        path.addCurve(to: CGPoint(x: 0.69515*width, y: 0.19699*height), control1: CGPoint(x: 0.7487*width, y: 0.24481*height), control2: CGPoint(x: 0.71107*width, y: 0.22394*height))
        path.addCurve(to: CGPoint(x: 0.64016*width, y: 0.1283*height), control1: CGPoint(x: 0.67923*width, y: 0.17004*height), control2: CGPoint(x: 0.65173*width, y: 0.14221*height))
        path.addCurve(to: CGPoint(x: 0.57069*width, y: 0.08744*height), control1: CGPoint(x: 0.62858*width, y: 0.11439*height), control2: CGPoint(x: 0.58371*width, y: 0.09352*height))
        path.addCurve(to: CGPoint(x: 0.50846*width, y: 0.05179*height), control1: CGPoint(x: 0.55766*width, y: 0.08135*height), control2: CGPoint(x: 0.52582*width, y: 0.06309*height))
        path.addCurve(to: CGPoint(x: 0.43899*width, y: 0.0257*height), control1: CGPoint(x: 0.49109*width, y: 0.04049*height), control2: CGPoint(x: 0.46215*width, y: 0.03092*height))
        path.addCurve(to: CGPoint(x: 0.35795*width, y: 0.02049*height), control1: CGPoint(x: 0.41583*width, y: 0.02049*height), control2: CGPoint(x: 0.39847*width, y: 0.02397*height))
        path.addCurve(to: CGPoint(x: 0.26243*width, y: 0.00397*height), control1: CGPoint(x: 0.31742*width, y: 0.01701*height), control2: CGPoint(x: 0.29572*width, y: 0.00397*height))
        path.addCurve(to: CGPoint(x: 0.16402*width, y: 0.02397*height), control1: CGPoint(x: 0.22914*width, y: 0.00397*height), control2: CGPoint(x: 0.18138*width, y: 0.01875*height))
        path.addCurve(to: CGPoint(x: 0.08008*width, y: 0.05614*height), control1: CGPoint(x: 0.14665*width, y: 0.02918*height), control2: CGPoint(x: 0.09455*width, y: 0.05005*height))
        path.addCurve(to: CGPoint(x: 0.04245*width, y: 0.08222*height), control1: CGPoint(x: 0.06561*width, y: 0.06222*height), control2: CGPoint(x: 0.05113*width, y: 0.07266*height))
        path.addCurve(to: CGPoint(x: 0.01206*width, y: 0.12569*height), control1: CGPoint(x: 0.03377*width, y: 0.09178*height), control2: CGPoint(x: 0.02074*width, y: 0.11787*height))
        path.addCurve(to: CGPoint(x: 0.01206*width, y: 0.16047*height), control1: CGPoint(x: 0.00338*width, y: 0.13352*height), control2: CGPoint(x: 0.00627*width, y: 0.15352*height))
        path.addCurve(to: CGPoint(x: 0.02508*width, y: 0.19525*height), control1: CGPoint(x: 0.01785*width, y: 0.16743*height), control2: CGPoint(x: 0.02508*width, y: 0.18221*height))
        path.addCurve(to: CGPoint(x: 0.041*width, y: 0.22916*height), control1: CGPoint(x: 0.02508*width, y: 0.20829*height), control2: CGPoint(x: 0.02508*width, y: 0.21264*height))
        path.addCurve(to: CGPoint(x: 0.08297*width, y: 0.26568*height), control1: CGPoint(x: 0.05692*width, y: 0.24568*height), control2: CGPoint(x: 0.06126*width, y: 0.25177*height))
        path.addCurve(to: CGPoint(x: 0.15823*width, y: 0.28655*height), control1: CGPoint(x: 0.10468*width, y: 0.27959*height), control2: CGPoint(x: 0.13507*width, y: 0.28394*height))
        path.addCurve(to: CGPoint(x: 0.23638*width, y: 0.27698*height), control1: CGPoint(x: 0.18138*width, y: 0.28915*height), control2: CGPoint(x: 0.20888*width, y: 0.28568*height))
        path.addCurve(to: CGPoint(x: 0.28703*width, y: 0.24481*height), control1: CGPoint(x: 0.26388*width, y: 0.26829*height), control2: CGPoint(x: 0.27545*width, y: 0.25611*height))
        path.addCurve(to: CGPoint(x: 0.28414*width, y: 0.20829*height), control1: CGPoint(x: 0.29861*width, y: 0.23351*height), control2: CGPoint(x: 0.28414*width, y: 0.21612*height))
        path.addCurve(to: CGPoint(x: 0.27256*width, y: 0.17265*height), control1: CGPoint(x: 0.28414*width, y: 0.20047*height), control2: CGPoint(x: 0.2798*width, y: 0.18482*height))
        path.addCurve(to: CGPoint(x: 0.20888*width, y: 0.15786*height), control1: CGPoint(x: 0.26532*width, y: 0.16047*height), control2: CGPoint(x: 0.23783*width, y: 0.15786*height))
        path.addCurve(to: CGPoint(x: 0.16691*width, y: 0.16482*height), control1: CGPoint(x: 0.17994*width, y: 0.15786*height), control2: CGPoint(x: 0.18283*width, y: 0.16569*height))
        path.addCurve(to: CGPoint(x: 0.16981*width, y: 0.11613*height), control1: CGPoint(x: 0.15099*width, y: 0.16395*height), control2: CGPoint(x: 0.15678*width, y: 0.12656*height))
        path.addCurve(to: CGPoint(x: 0.24072*width, y: 0.11613*height), control1: CGPoint(x: 0.18283*width, y: 0.1057*height), control2: CGPoint(x: 0.21322*width, y: 0.117*height))
        path.addCurve(to: CGPoint(x: 0.29137*width, y: 0.10483*height), control1: CGPoint(x: 0.26272*width, y: 0.11543*height), control2: CGPoint(x: 0.28366*width, y: 0.1083*height))
        path.addCurve(to: CGPoint(x: 0.32177*width, y: 0.11352*height), control1: CGPoint(x: 0.29716*width, y: 0.11091*height), control2: CGPoint(x: 0.29572*width, y: 0.10743*height))
        path.addCurve(to: CGPoint(x: 0.36952*width, y: 0.13787*height), control1: CGPoint(x: 0.34782*width, y: 0.11961*height), control2: CGPoint(x: 0.35939*width, y: 0.13439*height))
        path.addCurve(to: CGPoint(x: 0.39268*width, y: 0.13961*height), control1: CGPoint(x: 0.37965*width, y: 0.14134*height), control2: CGPoint(x: 0.37965*width, y: 0.13526*height))
        path.addCurve(to: CGPoint(x: 0.40136*width, y: 0.16917*height), control1: CGPoint(x: 0.4057*width, y: 0.14395*height), control2: CGPoint(x: 0.38978*width, y: 0.1596*height))
        path.addCurve(to: CGPoint(x: 0.44912*width, y: 0.16917*height), control1: CGPoint(x: 0.41294*width, y: 0.17873*height), control2: CGPoint(x: 0.43754*width, y: 0.16569*height))
        path.addCurve(to: CGPoint(x: 0.44912*width, y: 0.19873*height), control1: CGPoint(x: 0.4607*width, y: 0.17265*height), control2: CGPoint(x: 0.44188*width, y: 0.19177*height))
        path.addCurve(to: CGPoint(x: 0.47517*width, y: 0.20134*height), control1: CGPoint(x: 0.45636*width, y: 0.20568*height), control2: CGPoint(x: 0.46649*width, y: 0.19873*height))
        path.addCurve(to: CGPoint(x: 0.47807*width, y: 0.23612*height), control1: CGPoint(x: 0.48385*width, y: 0.20395*height), control2: CGPoint(x: 0.47228*width, y: 0.22916*height))
        path.addCurve(to: CGPoint(x: 0.49543*width, y: 0.24133*height), control1: CGPoint(x: 0.4827*width, y: 0.24168*height), control2: CGPoint(x: 0.49157*width, y: 0.24191*height))
        path.addCurve(to: CGPoint(x: 0.49688*width, y: 0.25524*height), control1: CGPoint(x: 0.4935*width, y: 0.24336*height), control2: CGPoint(x: 0.49109*width, y: 0.24898*height))
        path.addCurve(to: CGPoint(x: 0.4853*width, y: 0.28394*height), control1: CGPoint(x: 0.51714*width, y: 0.28133*height), control2: CGPoint(x: 0.49688*width, y: 0.2735*height))
        path.addCurve(to: CGPoint(x: 0.47662*width, y: 0.30915*height), control1: CGPoint(x: 0.47372*width, y: 0.29437*height), control2: CGPoint(x: 0.48385*width, y: 0.30046*height))
        path.addCurve(to: CGPoint(x: 0.41005*width, y: 0.33089*height), control1: CGPoint(x: 0.46938*width, y: 0.31785*height), control2: CGPoint(x: 0.4332*width, y: 0.31959*height))
        path.addCurve(to: CGPoint(x: 0.37821*width, y: 0.36045*height), control1: CGPoint(x: 0.38689*width, y: 0.34219*height), control2: CGPoint(x: 0.39557*width, y: 0.3448*height))
        path.addCurve(to: CGPoint(x: 0.32177*width, y: 0.38914*height), control1: CGPoint(x: 0.36084*width, y: 0.3761*height), control2: CGPoint(x: 0.33913*width, y: 0.37349*height))
        path.addCurve(to: CGPoint(x: 0.31163*width, y: 0.43696*height), control1: CGPoint(x: 0.3044*width, y: 0.40479*height), control2: CGPoint(x: 0.31453*width, y: 0.42305*height))
        path.addCurve(to: CGPoint(x: 0.28993*width, y: 0.47957*height), control1: CGPoint(x: 0.30874*width, y: 0.45088*height), control2: CGPoint(x: 0.29716*width, y: 0.45435*height))
        path.addCurve(to: CGPoint(x: 0.28993*width, y: 0.54912*height), control1: CGPoint(x: 0.28269*width, y: 0.50478*height), control2: CGPoint(x: 0.29137*width, y: 0.52565*height))
        path.addCurve(to: CGPoint(x: 0.27401*width, y: 0.58217*height), control1: CGPoint(x: 0.28848*width, y: 0.5726*height), control2: CGPoint(x: 0.25809*width, y: 0.57608*height))
        path.addCurve(to: CGPoint(x: 0.30729*width, y: 0.62564*height), control1: CGPoint(x: 0.28993*width, y: 0.58825*height), control2: CGPoint(x: 0.30295*width, y: 0.6126*height))
        path.addCurve(to: CGPoint(x: 0.34203*width, y: 0.66737*height), control1: CGPoint(x: 0.31163*width, y: 0.63868*height), control2: CGPoint(x: 0.3319*width, y: 0.65694*height))
        path.addCurve(to: CGPoint(x: 0.3565*width, y: 0.70563*height), control1: CGPoint(x: 0.35216*width, y: 0.67781*height), control2: CGPoint(x: 0.35505*width, y: 0.69606*height))
        path.addCurve(to: CGPoint(x: 0.40281*width, y: 0.73519*height), control1: CGPoint(x: 0.35795*width, y: 0.71519*height), control2: CGPoint(x: 0.39413*width, y: 0.72998*height))
        path.addCurve(to: CGPoint(x: 0.42886*width, y: 0.76562*height), control1: CGPoint(x: 0.41149*width, y: 0.74041*height), control2: CGPoint(x: 0.43175*width, y: 0.7604*height))
        path.addCurve(to: CGPoint(x: 0.3319*width, y: 0.74475*height), control1: CGPoint(x: 0.42597*width, y: 0.77084*height), control2: CGPoint(x: 0.36229*width, y: 0.75345*height))
        path.addCurve(to: CGPoint(x: 0.2002*width, y: 0.70998*height), control1: CGPoint(x: 0.3015*width, y: 0.73606*height), control2: CGPoint(x: 0.23493*width, y: 0.72128*height))
        path.addCurve(to: CGPoint(x: 0.12928*width, y: 0.68215*height), control1: CGPoint(x: 0.16547*width, y: 0.69867*height), control2: CGPoint(x: 0.15968*width, y: 0.68737*height))
        path.addCurve(to: CGPoint(x: 0.05548*width, y: 0.70215*height), control1: CGPoint(x: 0.09889*width, y: 0.67694*height), control2: CGPoint(x: 0.07284*width, y: 0.69259*height))
        path.addCurve(to: CGPoint(x: 0.05548*width, y: 0.73519*height), control1: CGPoint(x: 0.03811*width, y: 0.71171*height), control2: CGPoint(x: 0.04245*width, y: 0.7265*height))
        path.addCurve(to: CGPoint(x: 0.18862*width, y: 0.76823*height), control1: CGPoint(x: 0.0685*width, y: 0.74388*height), control2: CGPoint(x: 0.15823*width, y: 0.7604*height))
        path.addCurve(to: CGPoint(x: 0.25809*width, y: 0.80736*height), control1: CGPoint(x: 0.21901*width, y: 0.77606*height), control2: CGPoint(x: 0.23927*width, y: 0.79171*height))
        path.addCurve(to: CGPoint(x: 0.25809*width, y: 0.85952*height), control1: CGPoint(x: 0.2769*width, y: 0.82301*height), control2: CGPoint(x: 0.25664*width, y: 0.84648*height))
        path.addCurve(to: CGPoint(x: 0.30295*width, y: 0.88909*height), control1: CGPoint(x: 0.25953*width, y: 0.87257*height), control2: CGPoint(x: 0.28124*width, y: 0.87779*height))
        path.addCurve(to: CGPoint(x: 0.34203*width, y: 0.92735*height), control1: CGPoint(x: 0.32466*width, y: 0.90039*height), control2: CGPoint(x: 0.32755*width, y: 0.9143*height))
        path.addCurve(to: CGPoint(x: 0.35197*width, y: 0.9623*height), control1: CGPoint(x: 0.3565*width, y: 0.94038*height), control2: CGPoint(x: 0.35197*width, y: 0.95187*height))
        path.addCurve(to: CGPoint(x: 0.34203*width, y: 0.99603*height), control1: CGPoint(x: 0.35197*width, y: 0.97065*height), control2: CGPoint(x: 0.34203*width, y: 0.9885*height))
        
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


