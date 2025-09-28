//
//  Screen2View.swift
//  OtusTask1
//
//  Created by Ravan on 07.09.25.
//

import SwiftUI

struct Screen1View: View {
    
    @EnvironmentObject var appState: AppState
    
    @StateObject var viewModel: Screen1ViewModel
    @State var isLinkActive: Bool = false
    
//    init(viewModel: Screen1ViewModel) {
//        _viewModel = StateObject(wrappedValue: viewModel)
//    }
    
    var body: some View {
        ZStack {
            NavigationLink("", isActive: $isLinkActive) {
                Screen2View(viewModel: Screen2View.Screen2ViewModel())
                
            }
            
            Button("Open 2 View") {
                isLinkActive.toggle()
                appState.selectedFlow = .screen2
                appState.selectedItemInSecondTabList = Int.random(in: 0...10)
                print("vibran etot item \(String(describing: appState.selectedItemInSecondTabList))")
            }
        }
        .navigationTitle("test")
    }
    
}
