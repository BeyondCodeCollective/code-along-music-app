//
//  Playlist.swift


import Foundation
import SwiftUI


struct PlaylistSt: Hashable, Codable, Identifiable {
    var id: Int
    var name: String
    var creator: String
    var description: String
    var playlistid: String
    var isFavorite: Bool
    var isFeatured: Bool
    
    var mood: Category
    enum Category: String, CaseIterable, Codable{
        case goodvibes = "Good Vibes"
        case danceparty = "Dance Party"
        case roadtrip = "Roadtrip"
        case vibecoding = "Vibe Coding"
        case chill = "Chill"
        case throwback = "Throwback"
    }
    
    private var imageName: String
    var image: Image{
        Image(imageName)
    }
    
    private var albumImage: String
    var album: Image{
        Image(albumImage)
    }
    
    
}
