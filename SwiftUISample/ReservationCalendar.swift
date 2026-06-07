//
//  ReservationCalendar.swift
//  SwiftUISample
//
//  Created by Ali Ibraheem on 07/06/2026.
//

import SwiftUI

struct ReservationCalendar: View {
    @State private var date=Date()
    var body: some View {
        Form{
            HStack(){
                DatePicker("Start Date",
                selection: $date,
                in: Date()...,
                displayedComponents: [.date,.hourAndMinute])
                Spacer()
                Button(action:{ print("do something!") }){
                    Label("Done",systemImage: "checkmark.circle")
                }
                .padding(20)
            }
            Text("Date is \(date.formatted(date: .long, time: .standard))")
        }
    }
}

#Preview {
    ReservationCalendar()
}
