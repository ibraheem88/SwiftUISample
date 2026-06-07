//
//  ReservationForm.swift
//  SwiftUISample
//
//  Created by Ali Ibraheem on 14/04/2026.
//

import SwiftUI

struct ReservationForm: View {
    @State var inputValue:String=""
    var body: some View {
        VStack{
            Form{
                TextField("Type your name", text: $inputValue,
                          onEditingChanged:({
                    res in print(res)
                }))
                .onChange(of: inputValue) { _, newValue in
                    print(newValue)
                }
                .onSubmit {
                    print("Submitted")
                }
            }
            MainView()
        }
    }
}

#Preview {
    ReservationForm()
}
