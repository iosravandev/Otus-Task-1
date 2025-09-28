//
//  UIKitButton.swift
//  OtusTask1
//
//  Created by Ravan on 14.09.25.
//

import SwiftUI

struct UIKitButton: UIViewRepresentable {
    
    var title: String
    var action: () -> Void
    
    class Coordinator: NSObject {
        
        var parent: UIKitButton
        
        init(parent: UIKitButton) {
            self.parent = parent
        }
        
        @objc func buttonTapped() {
            parent.action()
        }
    }
    
    func makeUIView(context: Context) -> UIButton {
        let button = UIButton()
        button.setTitle(title, for: .normal)
        button.backgroundColor = .blue
        button.addTarget(context.coordinator, action: #selector(Coordinator.buttonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
    
    func updateUIView(_ uiView: UIButton, context: Context) {
        uiView.setTitle(title, for: .normal)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
}
