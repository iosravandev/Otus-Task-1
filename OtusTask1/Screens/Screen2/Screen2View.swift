//
//  Screen1View.swift
//  OtusTask1
//
//  Created by Ravan on 07.09.25.
//

import SwiftUI

struct Screen2View: View {
    
    @ObservedObject var viewModel: Screen2ViewModel
    @EnvironmentObject var appState: AppState
    
    @State private var selection: String? = nil
    
    init(viewModel: Screen2ViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        NavigationView{
            List{
                ForEach(viewModel.items, id: \.self) { item in
                    NavigationLink(
                        destination: Text(item),
                        tag: item,
                        selection: $selection
                    ) {
                        Text(item)
                    }
                }
            }
            .onAppear {
                openFromAppState()
                appState.selectedItemInSecondTabList = nil
            }
            
        } .navigationTitle("NavigationViewList")
    }
    
    private func openFromAppState() {
        guard let idx = appState.selectedItemInSecondTabList,
              viewModel.items.indices.contains(idx) else { return }

        DispatchQueue.main.async {
            selection = viewModel.items[idx]
        }
    }
    
}
