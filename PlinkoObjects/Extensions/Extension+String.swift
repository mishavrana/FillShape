import Foundation
import SwiftUI

import UIKit
import SwiftUI

extension String {
    func attributedString(font: UIFont? = nil,
                          maxLineHeight: CGFloat? = nil,
                          minLineHeight: CGFloat? = nil,
                          lineHeightMultiple: CGFloat? = nil,
                          textAlignment: NSTextAlignment? = nil,
                          textColor: Color? = nil,
                          kerning: CGFloat? = nil) -> NSAttributedString {
        
        var attributes: [NSAttributedString.Key: Any] = [:]
        
        let paragraphStyle = NSMutableParagraphStyle()
        
        // Apply font
        if let font = font {
            attributes[.font] = font
        }
        
        // Apply max line height
        if let maxLineHeight = maxLineHeight {
            paragraphStyle.maximumLineHeight = maxLineHeight
        }
        
        // Apply min line height
        if let minLineHeight = minLineHeight {
            paragraphStyle.minimumLineHeight = minLineHeight
        }
        
        // Apply line height multiple
        if let lineHeightMultiple = lineHeightMultiple {
            paragraphStyle.lineHeightMultiple = lineHeightMultiple
        }
        
        // Apply text alignment
        if let textAlignment = textAlignment {
            paragraphStyle.alignment = textAlignment
        }
        
        // Apply text color
        if let textColor = textColor {
            attributes[.foregroundColor] = UIColor(textColor)
        }
        
        // Apply kerning
        if let kerning = kerning {
            attributes[.kern] = kerning
        }
        
        // Apply paragraph style if any properties were set
        attributes[.paragraphStyle] = paragraphStyle
        
        return NSAttributedString(string: self, attributes: attributes)
    }
}

extension String {
    /// Returns a new string where all newline characters (\n) are replaced with white spaces.
    var replacingNewlinesWithSpaces: String {
        return self.replacingOccurrences(of: "\n", with: " ")
    }
}
