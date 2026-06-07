//
//  MyTabView.swift
//  SwiftUISample
//
//  Created by Ali Ibraheem on 07/06/2026.
//

import SwiftUI

struct MyTabView: View {
    @State var showLogo=true
    var body: some View {
        VStack(spacing: 20){
            TabView{
                NavigationView{
                        NavigationLink("Home"){
                            MyView(showLogo: $showLogo)
                        }.navigationTitle("Little Lemon")
                    }
                .tabItem{
                    Label("Home",systemImage: "person.fill")
                }
                ReservationCalendar()
                    .tabItem{
                        Label("",systemImage: "square.and.arrow.up")
                    }
                ReservationForm()
                    .tabItem{
                        Label("",systemImage: "trash")
                    }
                
            }
            
        }
    }
}

#Preview {
    MyTabView()
}
