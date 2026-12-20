//
//  ContentView.swift
//  BGC App
//
//

import SwiftUI

struct ContentView: View {
    var body: some View{
        PlaylistList()
    }
}
    #Preview{
        ContentView()
            .environment(ModelData())
    }
