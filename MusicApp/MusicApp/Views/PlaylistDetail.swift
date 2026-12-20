//
//  PlaylistDetail.swift
//  EP2-19
//

import SwiftUI
import MusicKit

struct PlaylistDetail: View {
    
    
    @Environment(ModelData.self) var modelData
    @State private var isMusicAuthorized: Bool = false
    
    private func requestMusicAuthorization() async {
        let status = await MusicAuthorization.request()
        switch status {
        case .authorized:
            isMusicAuthorized = true
        case .notDetermined:
            print("Error getting Apple Music Authorization: Not Determined")
        case .restricted:
            print("Error getting Apple Music Authorization: Restricted")
        case .denied:
            print("Error getting Apple Music Authorization: Denied")
        @unknown default:
            print("Error getting Apple Music Authorization: Unknown")
        }
    }
    
    let playlistID = MusicItemID("/playlist.playlistid")
    
    
    var playlist: PlaylistSt
    
    var playlistIndex: Int {
        modelData.playlists.firstIndex(where: { $0.id == playlist.id})!
    }
    
    var body: some View {
        @Bindable var modelData = modelData
        ScrollView {
            VStack(spacing: 0) {
                AlbumGeneric(album: playlist.album)
                    .album.resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                CircleImage(image: playlist.image)
                    .offset(y: -150)
                    .padding(.bottom, -130)
                    
                Spacer(minLength: 0)
                
                VStack(alignment: .leading) {
                    HStack {
                        Text(playlist.name)
                            .font(.title)
                        FavoriteButton(isSet: $modelData.playlists[playlistIndex].isFavorite)
                    }
                    HStack {
                        
                        Text("Created By: \(playlist.creator)")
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
                    

                        SongList(playlistID: playlistID)
                            .onAppear {
                                Task {
                                    await MusicAuthorization.request()
                                }
                            }
                    
                    
                }
                .padding()
                
                
            }
        
        }
        
        .navigationTitle(playlist.name)
        .navigationBarTitleDisplayMode(.inline)
    }
        
}

#Preview {
    let modelData = ModelData()
    return PlaylistDetail(playlist: modelData.playlists[0])
        .environment(modelData)
}
