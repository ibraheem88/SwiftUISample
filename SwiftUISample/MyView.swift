//
//  MyView.swift
//  SwiftUISample
//
//  Created by Ali Ibraheem on 09/04/2026.
//

import SwiftUI

struct MyView: View {
    @Binding var showLogo:Bool
    var body: some View {
        ZStack() {
            Image("colo")
                .resizable()
                .scaledToFill()
                .opacity(0.5)
                .clipped()
            VStack(alignment: .center) {
                Text ("Hello, world!")
                .frame(width: 200, height: 200)
                .font(.system(size: 50))
                .padding(10)
            HStack(alignment:.center) {
                Button("Show Logo"){
                    showLogo.toggle()
                }
                Button("Two"){}
            }.font(.system(size: 30))
            }
                    
        }
    }
}

#Preview {
    MyView(showLogo: .constant(true))
}
