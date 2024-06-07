import SwiftUI

struct HiddenNavigationLink<Destination: View>: View {
    @Binding var isActive: Bool
    
    var destination: Destination
    
    init(isActive: Binding<Bool>, @ViewBuilder destination: () -> Destination) {
        self._isActive = isActive
        self.destination = destination()
    }
    
    var body: some View {
        NavigationLink(isActive: $isActive) {
            destination
        } label: {
            Text("")
        }
        .opacity(0)
    }
}

extension View {
    func hiddenNavigationLink<Destination: View>(
        isActive: Binding<Bool>,
        @ViewBuilder destination: () -> Destination
    ) -> some View {
        self
            .background { HiddenNavigationLink(isActive: isActive, destination: destination) }
    }
}
