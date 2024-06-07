import Foundation
import SwiftUI

extension View {
    func readSize(onChange: @escaping (CGSize) -> Void) -> some View {
        background(
            GeometryReader { geometryProxy in
                Color.clear
                    .preference(key: SizePreferenceKey.self, value: geometryProxy.size)
            }
        )
        .onPreferenceChange(SizePreferenceKey.self, perform: onChange)
    }
}

private struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero
    static func reduce(value: inout CGSize, nextValue: () -> CGSize) {}
}

enum PaddingKey {
    case top
    case leading
    case bottom
    case trailing
    case vertical
    case horizontal
}

extension View {
    func padding(_ paddings: [PaddingKey: CGFloat]) -> some View {
        let topPadding = paddings[.top] ?? 0
        let leadingPadding = paddings[.leading] ?? 0
        let bottomPadding = paddings[.bottom] ?? 0
        let trailingPadding = paddings[.trailing] ?? 0
        let horizontal = paddings[.horizontal] ?? 0
        let vertical = paddings[.vertical] ?? 0
        
        return padding(.top, topPadding)
            .padding(.leading, leadingPadding)
            .padding(.bottom, bottomPadding)
            .padding(.trailing, trailingPadding)
            .padding(.horizontal, horizontal)
            .padding(.vertical, vertical)
    }
}

extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

extension View {
    func getBounds() -> CGRect {
        return UIScreen.main.bounds
    }
}

extension View {
    func backgroundImage(image: ImageResource, offsetY: CGFloat = 0) -> some View {
        self
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                ZStack {
                    Rectangle().fill(.clear)
                        .background {
                            Image(image)
                                .resizable()
                                .scaledToFill()
                                .ignoresSafeArea()
                                .offset(y: offsetY)
                        }
                }
                .ignoresSafeArea()
            }
    }
}
