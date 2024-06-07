import SwiftUI
import SwiftUIIntrospect

struct ProfileScreen: View {
    @StateObject private var profileViewModel = ProfileScreenViewModel()
    
    @State private var isShowingCamera: Bool = false
    @State private var isShowingActionSheet: Bool = false
    @State private var isShowingImagePicker: Bool = false
    @State private var name: String = UserDefaults.user.name
    @State private var uiTextField: UITextField?
    @State private var nameIsEditable = false
    
    @Binding var isShowing: Bool
    
    var body: some View {
        VStack(spacing: 40) {
            VStack(spacing: 28) {
                Text("Profile")
                    .font(.nicoMoji(size: 28))
                    .foregroundStyle(.customYellow)
                avatar
                
                textField
                
                Button("Ok") {
                    withAnimation(.linear(duration: 0.3)) {
                        isShowing = false
                    }
                }
                .mainButtonStyle()
            }
        }
        .padding(.vertical, 48)
        .padding(.horizontal, 20)
        .frame(maxWidth: 353, alignment: .top)
        .background {
            Image(.modalBackground)
                .resizable()
        }
        .onAppear { name = UserDefaults.user.name }
        .actionSheet(isPresented: $isShowingActionSheet) {
            ActionSheet(
                title: Text("Choose"),
                buttons: [
                    .cancel(),
                    .default(Text("Cam")) {
                        isShowingCamera = true
                    },
                    .default(Text("Photos")) {
                        isShowingImagePicker = true
                    }
                ]
            )
        }
        .sheet(isPresented: $isShowingImagePicker) {
            ImagePicker { image in
                DispatchQueue.main.async {
                    profileViewModel.setUserProfileImage(image: image)
                }
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .sheet(isPresented: $isShowingCamera) {
            CameraView { image in
                DispatchQueue.main.async {
                    profileViewModel.setUserProfileImage(image: image)
                }
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }
    
    @ViewBuilder
    private var avatar: some View {
        Group {
            if let uiImage = profileViewModel.user.profileImage {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
            } else {
                Image(.avatarBig)
            }
        }
        .overlay {
            Circle()
                .strokeBorder( .customYellow, lineWidth: 2)
        }
        .overlay(alignment: .bottom) {
            Image(.plus)
                .resizable()
                .frame(width: 24, height: 24)
                .offset(y: 12)
        }
        .onTapGesture {
            isShowingActionSheet = true
        }
    }
    
    private var textField: some View {
        HStack {
            TextField(name, text: $name)
                .font(.nicoMoji(size: 20))
                .foregroundStyle(.white)
                .disabled(!nameIsEditable)
                .introspect(.textField, on: .iOS(.v15, .v16, .v17)) { textField in
                    DispatchQueue.main.async {
                        self.uiTextField = textField
                    }
                }
                .multilineTextAlignment(.center)
            
            Group {
                if nameIsEditable {
                    Image(.save)
                        .onAppear {
                            uiTextField?.becomeFirstResponder()
                        }
                } else {
                    Image(.edit)
                }
            }
            .onTapGesture {
                if
                    nameIsEditable,
                    !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                {
                    profileViewModel.setUserName(name)
                    nameIsEditable = false
                    uiTextField?.resignFirstResponder()
                } else {
                    nameIsEditable = true
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(.customYellow, lineWidth: 2)
        }
    }
}

#Preview {
    ProfileScreen(isShowing: .constant(true))
}
