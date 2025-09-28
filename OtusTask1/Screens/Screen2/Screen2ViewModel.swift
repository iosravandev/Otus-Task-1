//
//  Screen1ViewModel.swift
//  OtusTask1
//
//  Created by Ravan on 07.09.25.
//

import Foundation
import Combine

extension Screen2View {
    
    enum Link {
        case detail(Screen1ViewModel)
    }
    
    enum Screen2ViewAction{
        case didTapButton
    }
    
    
    final class Screen2ViewModel: ObservableObject {

        @Published var items: [String] = (1...50).map { "Item \($0)" }
        @Published var isLinkActive: Bool = false
        @Published var link: Link? { didSet { isLinkActive = link != nil } }
        var action = PassthroughSubject<Screen2ViewAction, Never>()
        private var bindings = Set<AnyCancellable>()
        
        @Published var selectedItem: Int = 0 {
             didSet {
                 isLinkActive = true
             }
         }
        
        init() {
            print("init ScreenViewModel1")
            binds()
        }
        
        deinit {
            print("deinit ScreenViewModel1")
        }
        
        private func binds() {
            action
                .receive(on: DispatchQueue.main)
                .sink { [weak self] action in
                    guard let self else { return }
                    switch action {
                    case .didTapButton:
                        link = .detail(Screen1ViewModel())
                        print("didTapButton working")
                        self.selectedItem = Int.random(in: 0...50)
                    }
                }
                .store(in: &bindings)
        }
        
    }
    
}
