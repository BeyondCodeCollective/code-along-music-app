//
//  PlaylistList.swift
//

import SwiftUI

struct PlaylistList: View {
    
    @Environment(ModelData.self) var modelData
    
    @State private var showFavoritesOnly = false
    
    var filteredPlaylists: [PlaylistSt] {
        modelData.playlists.filter { playlist in
            (!showFavoritesOnly || playlist.isFavorite)
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                
                ForEach(filteredPlaylists) { playlist in
                    NavigationLink {
                        PlaylistDetail(playlist: playlist)
                    }
                    label: {
                        PlaylistRow(playlist: playlist)
                    }
                    
                }
            }
            .animation(.default, value: filteredPlaylists)
            .navigationTitle("Playlists")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showFavoritesOnly.toggle()
                    }){
                        
                        Text(showFavoritesOnly ? "Show All" : "Show Favorites")
                        }
                    }
                }
            }
        }
}

#Preview {
    PlaylistList()
        .environment(ModelData())
}
