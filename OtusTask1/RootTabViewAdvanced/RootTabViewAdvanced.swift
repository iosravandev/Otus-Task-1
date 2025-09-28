//
//  RootTabViewAdvanced.swift
//  OtusTask1
//
//  Created by Ravan on 09.09.25.
//

import SwiftUI

struct RootTabViewAdvanced: View {
    
    @Environment(\.scenePhase)var scenePhase
    @EnvironmentObject var state: AppState
    @ObservedObject var viewModel: RootTabViewModel
    
    var body: some View {
        ZStack {
            tabView
        }
        .onChange(of: scenePhase) { newPhase in
            print("scenePhase: ", newPhase)
        }
    }
    
    var tabView: some View {
        var handler: Binding<RootTabViewItem> {
            Binding(
                get: { state.selectedFlow },
                set: { newValue in
                    if newValue != state.selectedFlow {
                        state.selectedFlow = newValue
                    }
                }
            )
        }
        
        return CustomTabView(selection: handler, items: state.flows) { flow in
            ZStack{
                switch flow {
                case .screen1:
                    NavigationView{
                        Screen1View(viewModel: Screen1ViewModel())
                            .navigationBarTitleDisplayMode(.inline)
                            .navigationTitle("TabView 1")
                    }
                    .customTabBar()
                    .accentColor(Color.blue)
                    
                case .screen2:
                    NavigationView{
                        Screen2View(viewModel: viewModel.screen2ViewModel)
                            .navigationBarTitleDisplayMode(.inline)
                            .navigationTitle("TabView 2")
                    }
                    .customTabBar()
                    .accentColor(Color.blue)
                    
                case .screen3:
                    NavigationView{
                        Screen3View()
                            .navigationBarTitleDisplayMode(.inline)
                            .navigationTitle("TabView 3")
                    }
                    .customTabBar()
                    .accentColor(Color.blue)
                    
                case .screen4:
                    NavigationView{
                        Screen4View()
                            .navigationBarTitleDisplayMode(.inline)
                            .navigationTitle("TabView 4")
                    }
                    .customTabBar()
                    .accentColor(Color.blue)
                }
            }
            .background(Color.white)
            .environmentObject(state)
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarHidden(true)
        }
        .accentColor(Color.blue)
    }
}
