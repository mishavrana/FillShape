import Combine
import SpriteKit
import SwiftUI

protocol ObjectPlincoGameProtocol: SKScene {
    var gameIsOver: Bool { get set }
    var shape: SKShapeNode! { get set }
    var ballTypesAndAmount: Dictionary<BallType, Int> { get set }
    var ballsThatAreNotInGame: [BallType] { get }
    var smallBallsAmountLabel: SKLabelNode { get set }
    var mediumBallsAmountLabel : SKLabelNode { get set }
    var bigBallsAmountLabel: SKLabelNode { get set }
    var gameStateNotifier: PassthroughSubject<GameState, Never>? { get set }
    
    func createLabel()
    func createControllButtons(dropTheBall: @escaping (BallType) -> ())
    func reduceBallAmount(of type: BallType)
    func addBalls(xOffset: CGFloat)
    func checkTheBallAvailavle(of type: BallType) -> Bool
    func dropTheBall(_ type: BallType)
    func createShape()
    func checkBallOutOfShape(ballsThatCanRemain: Set<BallType>)
}

// MARK: - UI
extension ObjectPlincoGameProtocol {
    func createControllButtons(dropTheBall: @escaping (BallType) -> ()) {
        let buttonHeight: CGFloat = 120
        let buttonWidth = self.frame.width / 3 - 25
        let cornerRadius: CGFloat = 20
        let buttonYPosition: CGFloat = 28
                
        let smallButtonPosition = CGPoint(x: self.frame.minX + 20, y: buttonYPosition)
        let middleButtonPosition = CGPoint(x: self.frame.midX - buttonWidth / 2, y: buttonYPosition)
        let bigButtonPosition = CGPoint(x: self.frame.maxX - buttonWidth - 20, y: buttonYPosition)
        
        let smallButton = createControlButton(
            type: .small,
            position: smallButtonPosition,
            buttonWidth: buttonWidth,
            buttonHeight: buttonHeight,
            cornerRadius: cornerRadius
        ) { dropTheBall(.small) }
        
        let middleButton = createControlButton(
            type: .medium,
            position: middleButtonPosition,
            buttonWidth: buttonWidth,
            buttonHeight: buttonHeight,
            cornerRadius: cornerRadius
        ) { dropTheBall(.medium) }
        
        let bigButton = createControlButton(
            type: .big,
            position: bigButtonPosition,
            buttonWidth: buttonWidth,
            buttonHeight: buttonHeight,
            cornerRadius: cornerRadius
        ) { dropTheBall(.big) }
        
        self.addChild(smallButton)
        self.addChild(middleButton)
        self.addChild(bigButton)
    }
    
    private func createButtonBackground(
        buttonWidth: CGFloat,
        buttonHeight: CGFloat,
        cornerRadius: CGFloat) -> SKShapeNode
    {
        let buttonBackground = SKShapeNode(rect: CGRect(x: 0, y: 0, width: buttonWidth, height: buttonHeight), cornerRadius: cornerRadius)
        buttonBackground.strokeColor = .white
        buttonBackground.lineWidth = 2
        buttonBackground.fillColor = UIColor.white.withAlphaComponent(0.2)
        return buttonBackground
    }
    
    private func createButtonAction(
        buttonBackground: SKShapeNode,
        buttonAction: @escaping () -> ()) -> StyledButtonNode
    {
        let button = StyledButtonNode(
            buttonHeight: 40,
            buttonWidth: buttonBackground.frame.width - 24
        ) { buttonAction() }
        
        button.position = CGPoint(
            x: buttonBackground.frame.midX - button.frame.width / 2,
            y: buttonBackground.frame.minY + 15
        )
        return button
    }
    
    private func createBallImage(type: BallType, buttonBackground: SKShapeNode) -> SKSpriteNode {
        let ballImage = SKSpriteNode(imageNamed: type.image)
        ballImage.position = CGPoint(x: buttonBackground.frame.midX, y: buttonBackground.frame.midY + 15)
        return ballImage
    }
    
    func createBallsAmountLabel(type: BallType, buttonBackground: SKShapeNode) -> SKLabelNode {
        var ballsAmountLabel = SKLabelNode()
        
        if let ballsAmount = ballTypesAndAmount[type] {
            switch type {
            case .small:
                ballsAmountLabel = smallBallsAmountLabel
                ballsAmountLabel.text = "\(ballsAmount)"
            case .medium:
                ballsAmountLabel = mediumBallsAmountLabel
                ballsAmountLabel.text = "\(ballsAmount)"
            case .big:
                ballsAmountLabel = bigBallsAmountLabel
                ballsAmountLabel.text = "\(ballsAmount)"
            }
        }
        
        ballsAmountLabel.fontName = "NicoMoji-Regular"
        ballsAmountLabel.fontSize = 20
        ballsAmountLabel.fontColor = .white
        ballsAmountLabel.position = CGPoint(
            x: buttonBackground.frame.midX,
            y: buttonBackground.frame.midY + 35
        )
        ballsAmountLabel.zPosition = 1
        return ballsAmountLabel
    }
    
    func createControlButton(
        type: BallType,
        position: CGPoint,
        buttonWidth: CGFloat,
        buttonHeight: CGFloat,
        cornerRadius: CGFloat,
        buttonAction: @escaping () -> ()) -> SKShapeNode
    {
        let buttonBackground = createButtonBackground(
            buttonWidth: buttonWidth,
            buttonHeight: buttonHeight,
            cornerRadius: cornerRadius
        )
        let button = createButtonAction(buttonBackground: buttonBackground, buttonAction: buttonAction)
        let ballImage = createBallImage(type: type, buttonBackground: buttonBackground)
        let ballsAmountLabel = createBallsAmountLabel(type: type, buttonBackground: buttonBackground)
        
        buttonBackground.addChild(ballsAmountLabel)
        buttonBackground.addChild(button)
        buttonBackground.addChild(ballImage)
        buttonBackground.position = position
        buttonBackground.name = type.rawValue
        
        return buttonBackground
    }

    
    func createLabel() {
        let backgroundLabel = SKShapeNode(
            rect: CGRect(x: 0, y: 0, width: size.width - 40, height: 62),
            cornerRadius: 20)
        
        let textLabel = SKMultilineLabel(
            text: "Fill the object with marbles without going beyond the outline boundaries",
            labelWidth: backgroundLabel.frame.width - 20,
            pos: CGPoint(
                x: backgroundLabel.frame.midX,
                y: backgroundLabel.frame.midY),
            fontName: "Inter-Regular",
            fontSize: 16,
            fontColor: .black)
        
        backgroundLabel.addChild(textLabel)
        backgroundLabel.fillColor = UIColor.customYellow
        backgroundLabel.strokeColor = .clear
        
        let mediumButtonRowPosition = self.childNode(withName: BallType.medium.rawValue)
        
        backgroundLabel.position = CGPoint(
            x: self.frame.minX + 20,
            y: (mediumButtonRowPosition?.frame.maxY ?? 0) + 20
        )
        self.addChild(backgroundLabel)
    }
    
    func addBalls(xOffset: CGFloat = 0) {
        let safeAreaTop = UIApplication.keyWindow?.safeAreaInsets.top ?? 0
        
        let smallBallImage = SKSpriteNode(imageNamed: BallType.small.image)
        let mediumBallImage = SKSpriteNode(imageNamed: BallType.medium.image)
        let bigBallImage = SKSpriteNode(imageNamed: BallType.big.image)
        
        smallBallImage.name = BallType.small.image
        mediumBallImage.name = BallType.medium.image
        bigBallImage.name = BallType.big.image
        
        smallBallImage.position = CGPoint(
            x: self.frame.midX + xOffset,
            y: self.frame.maxY - safeAreaTop - 20
        )
        
        mediumBallImage.position = CGPoint(
            x: self.frame.midX + xOffset,
            y: smallBallImage.frame.minY - 20 - mediumBallImage.size.height / 2
        )
        
        bigBallImage.position = CGPoint(
            x: self.frame.midX + xOffset,
            y: mediumBallImage.frame.minY - 20 - bigBallImage.size.height / 2
        )
        
        self.addChild(smallBallImage)
        self.addChild(mediumBallImage)
        self.addChild(bigBallImage)
    }
}


// MARK: - CONTROLS
extension ObjectPlincoGameProtocol {
    
    func dropTheBall(_ type: BallType) {
        guard checkTheBallAvailavle(of: type) else { return }

        let ball = SKSpriteNode(imageNamed: type.image)
        ball.name = type.rawValue
        ball.alpha = 0
        self.addChild(ball)

        let dropTheBall = SKAction.run {
            self.setupBallPhysics(ball: ball, type: type)
        }
        
        let reduceBallAmount = SKAction.run {
            self.reduceBallAmount(of: type)
        }
        
        let removeBallImage = SKAction.run {
            self.removeBallImage(of: type)
        }
        
        let sequence = SKAction.sequence([reduceBallAmount, dropTheBall, removeBallImage])
        
        ball.run(sequence)
    }

    private func setupBallPhysics(ball: SKSpriteNode, type: BallType) {
        guard let startPosition = self.childNode(withName: type.image)?.position else { return }
        
        ball.position = CGPoint(x: startPosition.x, y: startPosition.y)
        ball.alpha = 1
        ball.physicsBody = SKPhysicsBody(circleOfRadius: type.radius)
        ball.physicsBody?.collisionBitMask = PhysicsCategory.all
        ball.physicsBody?.contactTestBitMask = PhysicsCategory.ball
        ball.physicsBody?.categoryBitMask = PhysicsCategory.ball
        // ball.physicsBody?.usesPreciseCollisionDetection = true
        ball.physicsBody?.angularVelocity = 0.5
        
        switch type {
        case .small: 
            ball.physicsBody?.mass = 0.3
        case .medium: 
            ball.physicsBody?.mass = 10
        case .big:
            ball.physicsBody?.mass = 30
        }
    }
    
    func reduceBallAmount(of type: BallType) {
        ballTypesAndAmount[type]? -= 1
        
        if let ballsAmount =  ballTypesAndAmount[type] {
            switch type {
            case .small:
                smallBallsAmountLabel.text = "\(ballsAmount)"
            case .medium:
                mediumBallsAmountLabel.text = "\(ballsAmount)"
            case .big:
                bigBallsAmountLabel.text = "\(ballsAmount)"
            }
        }
    }
    
    func removeBallImage(of type: BallType) {
        if ballTypesAndAmount[type] == 0 {
            removeNodeWithName(name: type.image)
        }
    }
    
    func checkTheBallAvailavle(of type: BallType) -> Bool {
        guard let ballsAmount = ballTypesAndAmount[type] else { return false }
        return ballsAmount > 0
    }
    
    func checkBallOutOfShape(ballsThatCanRemain: Set<BallType> = []) {
        let balls = children.filter { $0.physicsBody?.categoryBitMask == PhysicsCategory.ball }
        let ballsThatShouldBeUsed = Set(BallType.allCases).subtracting(ballsThatCanRemain)
        
        guard ballsThatShouldBeUsed.allSatisfy( { ballTypesAndAmount[$0] == 0 } ) else { return }
        
        let thereAreBallsNotInTheBox = balls.filter { ball in
            
            let ballPostionX = ball.position.x
            let ballPostionY = ball.position.y + ball.frame.height / 2 - 2
            
            let shapeMinX = shape.position.x
            let shapeMaxX: CGFloat = shapeMinX + shape.frame.width
            let shapeMinY: CGFloat = shape.position.y
            let shapeMaxY = shapeMinY + shape.frame.height
            
            return ballPostionX < shapeMinX ||
            ballPostionX > shapeMaxX ||
            ballPostionY < shapeMinY ||
            ballPostionY > shapeMaxY
        }
        
        let thereAreNoBalls = ballsThatShouldBeUsed.allSatisfy { ballType in
            ballTypesAndAmount[ballType] == 0
        }
        
        if 
            thereAreBallsNotInTheBox.count == 0 &&
            thereAreNoBalls &&
            !gameIsOver
        {
            gameStateNotifier?.send(.win)
            gameIsOver = true
        } else if thereAreNoBalls && !gameIsOver {
            gameStateNotifier?.send(.lose)
            gameIsOver = true
        }
    }
}
