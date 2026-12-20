//
//  ContentView.swift
//
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack{
            
            Image("DanielPlaylistGoodVibes")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
            
            CircleImage()
                .offset(y: -160)
                .padding(.bottom, -160)
            
            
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
                
                Divider()
                
                Text("About the Playlist")
                    .font(.title2)
                Text("Playlist description goes here!")
                    .font(.subheadline)
                
                Divider()
                
                Text("Songs")
                    .font(.title2)
                
            }
            .padding()
            
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
