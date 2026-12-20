//
//  SwiftUIView.swift
//

import SwiftUI

struct PlaylistRow: View {
    
    var playlist: PlaylistSt
    
    var body: some View {
        HStack{
            playlist.album
                .resizable()
                .frame(width: 50, height: 50)
            Text(playlist.name)
            
            Spacer()
            
            if playlist.isFavorite{
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
            }

        }
    }
}

#Preview {
    let playlistsArray = ModelData().playlists
    return Group{
        PlaylistRow(playlist: playlistsArray[0])
        PlaylistRow(playlist: playlistsArray[1])
        PlaylistRow(playlist: playlistsArray[2])
    }
}
