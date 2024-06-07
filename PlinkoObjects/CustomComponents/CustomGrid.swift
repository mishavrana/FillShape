import SwiftUI

struct VerticalGrid: View {
    var content: [AnyView]
    var elementsInRow: Int
    var spacingVertical: CGFloat = 0
    var spacingHorizontal: CGFloat = 0
    
    var onTapGesture: (Int) -> ()
    
    init(
        elementsInRow: Int = 2,
        spacingVertical: CGFloat = 0,
        spacingHorizontal: CGFloat = 0,
        content: [AnyView],
        onTapGesture: @escaping (Int) -> () = { _ in }
    ) {
        self.elementsInRow = elementsInRow
        self.content = content
        self.spacingVertical = spacingVertical
        self.spacingHorizontal = spacingHorizontal
        self.onTapGesture = onTapGesture
    }
    
    var body: some View {
        VStack(spacing: spacingVertical) {
            ForEach(0..<content.count, id: \.self) { index in
                if index % elementsInRow == 0 {
                    HStack(spacing: spacingHorizontal) {
                        ForEach(index..<min(index + elementsInRow, content.count)) { innerIndex in
                            content[innerIndex]
                                .onTapGesture {
                                    onTapGesture(innerIndex)
                                }
                        }
                    }
                }
            }
        }
    }
}

