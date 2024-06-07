import SwiftUI

struct InfoScreen: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 10) {
            navBar
                .padding(.horizontal, 20)
            ScrollView {
                VStack(spacing: 28) {
                    HStack(spacing: 16) {
                        Image(.logoMini)
                            .shadow(
                                color: Color(hex: "#7C4EFF").opacity(0.4),
                                radius: 6,
                                x: -4.67,
                                y: 2.67
                            )
                            .shadow(
                                color: Color(hex: "#7C4EFF").opacity(0.4),
                                radius: 6,
                                y: -4
                            )
                        Text("Welcome to\n\(Settings.name)!")
                            .font(.nicoMoji(size: 28))
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    
                    AutoHeightLabelView(attributedString: Settings.description.html2AttStr!)
                        .padding(.horizontal, 20)
                    
                }
                .padding(.top, 18)
            }
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .backgroundImage(image: .backgroundDark)
    }
    
    private var navBar: some View {
        HStack {
            SmallButton(enabledButton: .back, clickedButton: .backClicked) {
                dismiss()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    InfoScreen()
}


extension StringProtocol {
    var html2AttStr: NSAttributedString? {
        let data = Data(self.utf8)
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        return try? NSAttributedString(data: data, options: options, documentAttributes: nil)
    }
}
