//
//  PlaylistDetail.swift
//  EP2-19
//

import SwiftUI

struct PlaylistDetail: View {
    
    
    @Environment(ModelData.self) var modelData
    
    var playlist: PlaylistSt
    
    var playlistIndex: Int {
        modelData.playlists.firstIndex(where: { $0.id == playlist.id})!
    }
    
    var body: some View {
        
        @Bindable var modelData = modelData
        
                
                VStack(alignment: .leading){
                    
                    AlbumGeneric(album: playlist.album)
                        .album.resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                    
                    CircleImage(image: playlist.image)
                        .offset(x: 60, y: -160)
                        .padding(.bottom, -160)
                    
                    // Spacer(minLength: 0)
                    
                    HStack {
                        Text(playlist.name)
                            .font(.title)
                        
                        FavoriteButton(isSet: $modelData.playlists[playlistIndex].isFavorite)
                        
                    }
                    
                    HStack {
                        Text(playlist.mood)
                        
                        Spacer()
                        
                        Text(playlist.creator)
                        
                    }
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    Divider()
                    
                    Text("About \(playlist.name)")
                        .font(.title2)
                    
                    Text(playlist.description)
                    
                    Divider()
                    Text("Songs")
                        .font(.title2)
                    
                }
            .padding()
        
        .navigationTitle(playlist.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let modelData = ModelData()
    return PlaylistDetail(playlist: modelData.playlists[0])
        .environment(modelData)
}


