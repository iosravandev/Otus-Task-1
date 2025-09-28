//
//  CustomTabView.swift
//  OtusTask1
//
//  Created by Ravan on 10.09.25.
//

import SwiftUI

struct CustomTabView<Content: View>: View {
    
    @Binding var selection: RootTabViewItem
    let items: [RootTabViewItem]
    let content: (RootTabViewItem) -> Content
    
    var body: some View {
        ZStack {
            Spacer().customTabBar()
            ForEach(items, id: \.self) { item in
                content(item)
                    .isHidden(item != selection, isNeedRemove: true)
                    .animation(.easeInOut, value: selection)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
    
}

struct CustomTabBarModifier: ViewModifier {
    
    @EnvironmentObject var state: AppState
    
    func body(content: Content) -> some View {
        VStack(spacing: 0) {
            content
            
            Divider()
            HStack{
                ForEach(state.flows, id: \.self) { item in
                    Button {
                        state.selectedFlow = item
                    } label: {
                        VStack(spacing: 4) {
                            item.image
                            Text(item.title)
                                .font(.system(size: 9, weight: .semibold))
                        }
                        .foregroundColor(item == state.selectedFlow ? Color.accentColor : Color.primary)
                        .frame(maxWidth: .infinity)
                    }
                }
            }
            .padding(.top, 8)
            .padding(.bottom, 32)
            .background(Color.gray)
        } .ignoresSafeArea(.all)
    }
    
}

extension View {
    
    func customTabBar() -> some View {
        self.modifier(CustomTabBarModifier())
    }
    
    @ViewBuilder
    func isHidden(_ isHidden: Bool, isNeedRemove: Bool = false) -> some View {
        if isHidden {
            if !isNeedRemove {
                hidden()
            }
        } else { self }
    }
}
