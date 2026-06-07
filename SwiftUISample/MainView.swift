//
//  MainView.swift
//  SwiftUISample
//
//  Created by Ali Ibraheem on 07/06/2026.
//

import SwiftUI

struct MainView: View {
    @State var personCount: Int = 1
    @State var showLogo=true
        
        var body: some View {
                VStack {
                    if(showLogo){
                        Text("Little Lemon")
                    }
                    //MyView(showLogo: $showLogo)
                    Label("Lemon",systemImage: "bolt.fill")
                    Stepper {
                        Text("Reservation for: \(personCount)")
                    } onIncrement: {
                        personCount += 1
                    } onDecrement: {
                        personCount = (personCount == 1) ? 1 : personCount - 1
                    }
                }
                .padding()
        }
}

#Preview {
    MainView()
}
