//
//  PlaylistList.swift
//

import SwiftUI

struct PlaylistList: View {
    
    var body: some View {
        NavigationStack {
            List(playlistsArray) {playlist in
                NavigationLink {
                    PlaylistDetail(playlist: playlist)
                }
                label: {
                    PlaylistRow(playlist: playlist)
                }

            }
        }
    }
}
            
#Preview {
    PlaylistList()
}
