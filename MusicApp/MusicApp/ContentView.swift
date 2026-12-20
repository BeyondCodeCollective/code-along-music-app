//
//  ContentView.swift
//
//

import SwiftUI

struct ContentView: View {
    var body: some View {
            
            VStack(alignment: .leading){
                
                Text("Daniel's Playlist")
                    .font(.title)
                HStack{
                    Text("Mood: Good Vibes")
                        .font(.subheadline)
                    Spacer()
                    Text("By: Daniel")
                        .font(.subheadline)
                }
                
                
            }
            .padding()
            
            Spacer()
    }
}

#Preview {
    ContentView()
}
