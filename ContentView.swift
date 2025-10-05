//
//  ContentView.swift
//  GlowProject
//
//  Created by Archita Nemalikanti on 10/4/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                gradient: Gradient(stops: [
                    .init(color: Color(red: 83/255, green: 226/255, blue: 255/255), location: -0.0208),
                    .init(color: Color(red: 132/255, green: 0/255, blue: 255/255), location: 0.7616),
                    .init(color: Color(red: 255/255, green: 0/255, blue: 136/255), location: 1.5717)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            .overlay( // 👈 glitter stays *inside* the gradient’s bounds
                    Image("GlitterBackground")
                        .resizable()
                        .scaledToFill()
                        .opacity(0.9)
                        .ignoresSafeArea()
                )
            
            
            VStack(alignment: .leading, spacing: 60) { // 👈 alignment + spacing control
                    Text("hello, i'm glow.")
                        .font(.custom("DMSans-Regular", size: 45))
                        .foregroundColor(.white)

                    Text("i'm basically chatGPT, just hotter.")
                        .font(.custom("DMSans-Regular", size: 25))
                        .foregroundColor(.white)
                
                    Text("gonna need your name to get you onborded. ")
                        .font(.custom("DMSans-Regular", size: 25))
                        .foregroundColor(.white)
                
                
                }
                .padding(.leading, 25)
                .padding(.top, 72)
            
            
            
            
            
            
  
            
            

        }
    }
}

#Preview {
    ContentView()
}
