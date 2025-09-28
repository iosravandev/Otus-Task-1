//
//  AppState.swift
//  OtusTask1
//
//  Created by Ravan on 07.09.25.
//

import Combine

final class AppState: ObservableObject {
    
    @Published var selectedFlow = RootTabViewItem.screen1
    @Published var selectedItemInSecondTabList: Int? = nil
    
    let flows: [RootTabViewItem] = [.screen1, .screen2, .screen3, .screen4]
    
    // MARK: - Init

    init() {}

}
