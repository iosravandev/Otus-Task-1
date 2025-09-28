//
//  OtusTask1App.swift
//  OtusTask1
//
//  Created by Ravan on 07.09.25.
//

import SwiftUI

@main
struct OtusTask1App: App {
    
    @StateObject private var state: AppState = .init()
    
    var body: some Scene {
        WindowGroup {
            RootTabViewAdvanced(viewModel: RootTabViewModel())
                .environmentObject(state)
        }
    }
    
}
