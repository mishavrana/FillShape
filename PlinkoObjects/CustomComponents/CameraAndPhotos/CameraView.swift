//
//  CameraView.swift
//  Sling
//
//  Created by Misha Vrana on 15.04.2024.
//

import Foundation
import UIKit
import SwiftUI
import UniformTypeIdentifiers

public struct CameraView: UIViewControllerRepresentable {
    @Environment(\.dismiss) var dismiss
    public var onDone: (UIImage) -> Void
    
    public init(onDone: @escaping (UIImage) -> Void) {
        self.onDone = onDone
    }
    
    public class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        private var parent: CameraView
        private var onDone: (UIImage) -> Void
        
        public init(_ parent: CameraView, onDone: @escaping (UIImage) -> Void) {
            self.parent = parent
            self.onDone = onDone
        }
        
        public func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                self.onDone(image)
            }
            parent.dismiss()
        }
        
        public func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
        
    }
    
    public func makeCoordinator() -> Coordinator {
        Coordinator(self, onDone: onDone)
    }
    
    public func makeUIViewController(context: UIViewControllerRepresentableContext<CameraView>) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .camera
        picker.mediaTypes = [UTType.image.description, UTType.movie.description]
        picker.videoQuality = .typeHigh
        picker.additionalSafeAreaInsets = UIEdgeInsets(top: 0, left: 0, bottom: -picker.view.safeAreaInsets.bottom, right: 0)
        return picker
    }
    
    public func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<CameraView>) {}
}

