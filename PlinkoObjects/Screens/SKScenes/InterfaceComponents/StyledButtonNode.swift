import SpriteKit

class StyledButtonNode: SKShapeNode {
    var cornerRadius: CGFloat = 20.0
    var buttonHeight: CGFloat
    var buttonWidth: CGFloat
    var label: SKLabelNode
    
    var onTap: (() -> ())?
    var buttonEnabled = true
    
    var state: ButtonNodeState = .Active {
        didSet {
            switch state {
            case .Active:
                label.fontColor = .white
                self.isUserInteractionEnabled = true
                break
            case .Selected:
                label.fontColor = UIColor(red: 0.675, green: 0.22, blue: 0.035, alpha: 1)
                self.isUserInteractionEnabled = true
                break
            case .Hidden:
                self.isUserInteractionEnabled = false
                break
            }
        }
    }
    
    init(
        buttonHeight: CGFloat,
        buttonWidth: CGFloat,
        labelText: String = "USE",
        cornerRadius: CGFloat = 20.0,
        onTap: (() -> ())? = nil
    ) {
        self.buttonHeight = buttonHeight
        self.buttonWidth = buttonWidth
        self.label = SKLabelNode(text: labelText)
        self.cornerRadius = cornerRadius
        self.onTap = onTap
        super.init()
        self.setupButton()
        
        self.isUserInteractionEnabled = true
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupButton() {
        // Create button shape
        self.path = CGPath(roundedRect: CGRect(x: 0, y: 0, width: buttonWidth, height: buttonHeight), cornerWidth: cornerRadius, cornerHeight: cornerRadius, transform: nil)
        self.strokeColor = .clear
        
        // Add shadow
        let shadowNode = SKShapeNode(rect: CGRect(x: 0, y: -4, width: buttonWidth, height: buttonHeight), cornerRadius: cornerRadius)
        shadowNode.fillColor = UIColor(red: 0.675, green: 0.22, blue: 0.035, alpha: 1)
        shadowNode.alpha = 1.0
        shadowNode.zPosition = -1
        shadowNode.strokeColor = .clear
        self.addChild(shadowNode)
        
        // Create gradient background using SKTexture
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = CGRect(x: 0, y: 0, width: buttonWidth, height: buttonHeight)
        gradientLayer.colors = [
            UIColor(red: 1, green: 0.774, blue: 0.199, alpha: 1).cgColor,
            UIColor(red: 0.751, green: 0.459, blue: 0.018, alpha: 1).cgColor
        ]
        gradientLayer.locations = [0, 1]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)
        gradientLayer.cornerRadius = cornerRadius
        
        UIGraphicsBeginImageContext(gradientLayer.bounds.size)
        gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
        let backgroundImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        let backgroundTexture = SKTexture(image: backgroundImage!)
        let gradientSprite = SKSpriteNode(texture: backgroundTexture)
        gradientSprite.size = CGSize(width: buttonWidth, height: buttonHeight)
        gradientSprite.position = CGPoint(x: buttonWidth / 2, y: buttonHeight / 2)
        self.addChild(gradientSprite)
        
        // Add text label
        label.fontName = "NicoMoji-Regular"
        label.fontSize = 20
        label.fontColor = .white
        label.position = CGPoint(x: buttonWidth / 2, y: buttonHeight / 2 - label.frame.height / 2)
        label.zPosition = 1
        self.addChild(label)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if buttonEnabled{
            state = .Selected
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if buttonEnabled {
            if let onTap  { onTap() }
            state = .Active
        }
    }
}
