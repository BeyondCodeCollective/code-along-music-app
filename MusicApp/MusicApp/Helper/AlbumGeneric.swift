//
//  AlbumGeneric.swift
//  EP2-19
//
//

import SwiftUI

struct AlbumGeneric: View {
    
    var album: Image
    
    var body: some View {
        album
            .resizable()
            .scaledToFit()
            
    }
}

#Preview {
    AlbumGeneric(album: Image("Playlist1"))
}
