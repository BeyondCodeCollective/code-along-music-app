//
//  PlaylistList.swift
//

import SwiftUI

struct PlaylistList: View {
    
    var body: some View {
        List(playlistsArray) {playlist in
            PlaylistRow(playlist: playlist)
        }
    }
}
            
#Preview {
    PlaylistList()
}
