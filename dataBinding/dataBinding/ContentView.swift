//
//  ContentView.swift
//  dataBinding
//
//  Created by ddukk17 on 13.08.25.
//

import SwiftUI
struct ContentView: View {
   // state variable
   @State private var count = 0
   var body: some View {
      VStack {
         Text("Counter: \(count)").font(.largeTitle).border(.black, width: 4)
         
         // Passing count as a binding
         newView(count: $count)
      }
   }
}
struct newView: View {
   // Binding variable
   @Binding var count: Int
   var body: some View {
      Button("Increase Value") {
         count += 1
      }
      .frame(width: 130, height: 50)
      .background(.brown)
      .foregroundStyle(.white)
      .font(.headline)
   }
}
struct ContentView_Previews:
    PreviewProvider{
    static var previews:some View{
        ContentView()
    }
}

