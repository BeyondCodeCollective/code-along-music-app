//
//  Playlist.swift


import Foundation
import SwiftUI


struct PlaylistSt: Hashable, Codable, Identifiable {
    var id: Int
    var name: String
    var creator: String
    var mood: String
    var description: String
    var playlistid: String
    var isFavorite: Bool
    
    private var imageName: String
    var image: Image{
        Image(imageName)
    }
    
    private var albumImage: String
    var album: Image{
        Image(albumImage)
    }
    
    
}
