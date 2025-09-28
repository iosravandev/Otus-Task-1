//
//  Screen3View.swift
//  OtusTask1
//
//  Created by Ravan on 07.09.25.
//

import SwiftUI

struct Screen3View: View {
    
    @State private var isModalViewPresenting: Bool = false
    
    var body: some View {
        VStack{
            Text("View 3")
            Button("Открыть модальное окно") {
                isModalViewPresenting = true
            }
            .fullScreenCover(isPresented: $isModalViewPresenting) {
                modalView
            }
        }
    }
    
    var modalView: some View {
        VStack {
            Text("Это модальное окно")
            Button("Вернуться в приложение") {
                isModalViewPresenting = false
            }
        }
    }
}
