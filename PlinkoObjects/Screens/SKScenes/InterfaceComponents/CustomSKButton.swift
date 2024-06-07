import SpriteKit

enum ButtonNodeState {
    case Active, Selected, Hidden
}

class CustomButtonNode: SKSpriteNode {
    var onTap: (() -> ())?
    var image: String
    var imageClicked: String?
    var buttonEnabled = true
    
    init(image: String, imageClicked: String? = nil, onTap: (() -> ())? = nil) {
        self.image = image
        self.imageClicked = imageClicked
        self.onTap = onTap
        
        let texture = SKTexture(imageNamed: image)
        super.init(texture: texture, color: .clear, size: texture.size())
        
        self.isUserInteractionEnabled = true
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    var state: ButtonNodeState = .Active {
        didSet {
            switch state {
            case .Active:
                if let uiImage = UIImage(named: image) {
                    self.texture = SKTexture(image: uiImage)
                }
                self.isUserInteractionEnabled = true
                break
            case .Selected:
                if
                    let imageClicked,
                    let uiImage = UIImage(named: imageClicked)
                {
                    self.texture = SKTexture(image: uiImage)
                }
                self.isUserInteractionEnabled = true
                break
            case .Hidden:
                self.isUserInteractionEnabled = false
                break
            }
        }
    }
    
    // MARK: - TOUCH HANDLING
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        print("Touch begun")
        if buttonEnabled{
            state = .Selected
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        print("Touch ended")
        if buttonEnabled {
            if let onTap  { onTap() }
            state = .Active
        }
    }
}
