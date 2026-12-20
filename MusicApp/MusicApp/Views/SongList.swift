//
//  SongList.swift
//

import SwiftUI
import MusicKit

struct SongList: View {
    let playlistID: MusicItemID
    @State private var songs: [Song] = []
    @State private var playlistname: String = "Playlist"
    @State private var isLoading = false
    @State private var errorMessage: String?
    
    var body: some View {
        NavigationView {
            List(songs, id: \.id) { song in
                HStack {
                    if let artwork = song.artwork {
                        ArtworkImage(artwork, width: 50, height: 50)
                            .cornerRadius(8)
                    }
                    VStack(alignment: .leading) {
                        Text(song.title)
                            .font(.headline)
                        Text(song.artistName)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .overlay {
                if isLoading {
                    ProgressView("Loading Songs...")
                } else if let errorMessage = errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding()
                } else if songs.isEmpty {
                    Text("No songs found in this playlist.")
                    
                }
                    
            }
            .task {
                await fetchSongs(for: playlistID)
            }
            
        }
    }
    private func fetchSongs(for playlistID: MusicItemID) async {
        isLoading = true
        errorMessage = nil
        
        do {
        
            let authorizationStatus = await MusicAuthorization.request()
            guard authorizationStatus == .authorized else {
                errorMessage = "Music access is not authorized."
                isLoading = false
                return
        }
        
        var playlistRequest: MusicLibraryRequest<Playlist>
            playlistRequest = MusicLibraryRequest<Playlist>()

        let playlistResponse = try await playlistRequest.response()
        guard let playlist = playlistResponse.items.first else {
            errorMessage = "Playlist not found."
            isLoading = false
            return
        }
        
        self.playlistname = playlist.name ?? "Playlist"
        
        // Load tracks
        
        let tracks = try await playlist.with([.tracks]).tracks
        if let songs = tracks?.compactMap({ item in
            if case let .song(song) = item {
                return song
                
            }
            
            return nil
        }) {
            self.songs = songs
        }
    
    } catch {
        errorMessage = "Failed to fetch songs: \(error.localizedDescription)"
        print(error)
    }
    isLoading = false
    }
}

#Preview {
    SongList(playlistID: "pl.u-PzRpuLJkWVyd")
}
