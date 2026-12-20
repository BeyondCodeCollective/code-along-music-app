//
//  ModelData.swift
//


import Foundation

@Observable
class ModelData{
    var playlists: [PlaylistSt] = load("PlaylistData.JSON")
    
    init() {
        self.playlists = load("PlaylistData.JSON")
    }
    
    var features: [PlaylistSt] {
        playlists.filter { $0.isFeatured}
    }
    
    var categories: [String: [PlaylistSt]] {
        Dictionary(
            grouping: playlists,
            by: { $0.mood.rawValue }
            )
    }
}

var playlistsArray: [PlaylistSt] = load("PlaylistData.JSON")

func load<T: Decodable>(_ filename: String) -> T {
    let data: Data


    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
    else {
        fatalError("Couldn't find \(filename) in main bundle.")
    }


    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
    }


    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
    }
}
