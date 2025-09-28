//
//  RootTabViewModel.swift
//  OtusTask1
//
//  Created by Ravan on 09.09.25.
//

import Foundation

final class RootTabViewModel: ObservableObject {
    
    let screen1ViewModel: Screen1ViewModel
    let screen2ViewModel: Screen2View.Screen2ViewModel
    let screen3ViewModel: Screen3ViewModel
    let screen4ViewModel: Screen4ViewModel
    
    init() {
        screen1ViewModel = .init()
        screen2ViewModel = .init()
        screen3ViewModel = .init()
        screen4ViewModel = .init()
    }
    
    deinit {
        print("deinit RootTabViewModel")
    }
}
