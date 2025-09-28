//
//  Screen4View.swift
//  OtusTask1
//
//  Created by Ravan on 07.09.25.
//

import SwiftUI

struct Screen4View: View {
    
    @State private var counts: Int = 0
    
    var body: some View {
        
        VStack {
            
            Text("Count of taps on UIKIT BUTTON: \(counts)")
            
            UIKitButton(title: "UIKIT BUTTON") {
                counts += 1
            } .frame(height: 50)
            
        } . padding()
        
    }
    
}
