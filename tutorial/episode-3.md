# Episode 3: Categories and the home screen

You group playlists by mood and build a Featured home screen with rows of playlists. Episode 3 starts from the end of Episode 2 (`git checkout ep2-step26-runs`).

> **Reminder:** if the app crashes at launch, add the three lines from [Episode 2, Step 8 (Fix: the video skips this)](episode-2.md#step-8-add-the-missing-modeldata-line).

**Before you start.** Read the [main README](../README.md) first. It shows how to clone the repo and open the project in Xcode. The code in this tutorial comes straight from the repo, so your code should match it line for line.

**How to use this page.** Each step has the code to add and a checkpoint. A checkpoint is a git tag. If your app does not match, run the checkpoint command and compare your files with the repo.

**About the pictures.** The phone screenshots were taken in the iOS Simulator. Xcode editor screenshots are not included. Code blocks show exactly what to type there instead.

### Step 1: Add the Featured home screen and song list (this checkpoint does not build)

You add `CategoryHome` and `SongList`, and change `mood` from a `String` to a `Category`. **Heads up:** this checkpoint does not build. The line `var mood: Category` is there, but the `Category` enum is still commented out. Xcode reports `type PlaylistSt does not conform to protocol Decodable`. Step 2 finishes it.

Change **Model/Playlist.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -11,9 +11,18 @@ struct PlaylistSt: Hashable, Codable, Identifiable {
     var name: String
     var creator: String
-    var mood: String
     var description: String
     var playlistid: String
     var isFavorite: Bool
     
+    var mood: Category
+//    enum Category: String, CaseIterable, Codable{
+//        case goodvibes = "Good Vibes"
+//        case danceparty = "Dance Party"
+//        case roadtrip = "Roadtrip"
+//        case vibecoding = "Vibe Coding"
+//        case chill = "Chill"
+//        case throwback = "Throwback"
+//    }
+    
     private var imageName: String
     var image: Image{
```

Create **Views/CategoryHome.swift** and paste this in:

```swift
//
//  CategoryHome.swift

//

import SwiftUI

struct CategoryHome: View {
    @Environment(ModelData.self) var modelData
    
    
    var body: some View {
        NavigationSplitView {
            List {
                modelData.features[0].album
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
                    .clipped()
                    .listRowInsets(EdgeInsets())
                
                
                ForEach(modelData.categories.keys.sorted(), id: \.self) { key in
                    CategoryRow(categoryName:key, items: modelData.categories[key]!)
                }
                .listRowInsets(EdgeInsets())
            }
                .navigationTitle("Featured")
        } detail: {
            Text("Select a Playlist")
        }
    }
}

#Preview {
    CategoryHome()
        .environment(ModelData())
}
```

Replace everything in **Views/PlaylistDetail.swift** with this:

```swift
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
```

Create **Views/SongList.swift** and paste this in:

```swift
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
```

Checkpoint: `git checkout ep3-step13`

### Step 2: Finish the categories and the app icon

Add the `Category` enum, the `features` and `categories` helpers, the category row views, and the app icon (`BCCAppIcon.png`). Then `ContentView` becomes a tab bar with a Featured tab and a List tab.

Change **Model/ModelData.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -3,4 +3,5 @@
 //
 
+
 import Foundation
 
@@ -12,4 +13,15 @@ class ModelData{
         self.playlists = load("PlaylistData.JSON")
     }
+    
+    var features: [PlaylistSt] {
+        playlists.filter { $0.isFeatured}
+    }
+    
+    var categories: [String: [PlaylistSt]] {
+        Dictionary(
+            grouping: playlists,
+            by: { $0.mood.rawValue }
+            )
+    }
 }
 
```

Change **Model/Playlist.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -14,14 +14,15 @@ struct PlaylistSt: Hashable, Codable, Identifiable {
     var playlistid: String
     var isFavorite: Bool
+    var isFeatured: Bool
     
     var mood: Category
-//    enum Category: String, CaseIterable, Codable{
-//        case goodvibes = "Good Vibes"
-//        case danceparty = "Dance Party"
-//        case roadtrip = "Roadtrip"
-//        case vibecoding = "Vibe Coding"
-//        case chill = "Chill"
-//        case throwback = "Throwback"
-//    }
+    enum Category: String, CaseIterable, Codable{
+        case goodvibes = "Good Vibes"
+        case danceparty = "Dance Party"
+        case roadtrip = "Roadtrip"
+        case vibecoding = "Vibe Coding"
+        case chill = "Chill"
+        case throwback = "Throwback"
+    }
     
     private var imageName: String
```

Change **MusicApp.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -8,5 +8,5 @@ import SwiftUI
 
 @main
-struct EP1Only: App {
+struct EP328: App {
     var body: some Scene {
         WindowGroup {
```

Create **Views/CategoryItem.swift** and paste this in:

```swift
//
//  CategoryItem.swift
//

import SwiftUI

struct CategoryItem: View {
    var playlist: PlaylistSt
    
    var body: some View {
        VStack(alignment: .leading) {
            playlist.album
                .renderingMode(.original)
                .resizable()
                .frame(width: 155, height: 155)
                .cornerRadius(5)
            Text(playlist.name)
                .foregroundStyle(.primary)
                .font(.caption)
        }
        .padding(.leading, 15)
    }
}

#Preview {
    CategoryItem(playlist: ModelData().playlists[0])
}
```

Create **Views/CategoryRow.swift** and paste this in:

```swift
//
//  CategoryRow.swift
//

import SwiftUI

struct CategoryRow: View {
    
    var categoryName: String
    var items: [PlaylistSt]
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Text(categoryName)
                .font(.headline)
                .padding(.leading, 15)
                .padding(.top, 5)
            
            ScrollView(.horizontal, showsIndicators: false){
                HStack(alignment: .top, spacing: 0){
                    ForEach(items) {playlist in
                        NavigationLink{
                            PlaylistDetail(playlist: playlist)
                        } label: {
                            CategoryItem(playlist: playlist)
                        }
                    }
                }
            }
            .frame(height: 185)
    }
    }
}

#Preview {
    let playlists = ModelData().playlists
    CategoryRow(
        categoryName: playlists[0].mood.rawValue,
        items: Array(playlists.prefix(4))
        )
}
```

Change **Views/ContentView.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -1,6 +1,4 @@
 //
 //  ContentView.swift
-//  BGC App
-//
 //
 
@@ -8,6 +6,26 @@ import SwiftUI
 
 struct ContentView: View {
+    @State private var selection: Tab = .featured
+    
+    enum Tab {
+        case featured
+        case list
+    }
+    
     var body: some View{
-        PlaylistList()
+        TabView(selection: $selection) {
+            CategoryHome()
+                .tabItem{
+                    Label("Featured", systemImage: "star")
+                }
+                .tag(Tab.featured)
+            
+            PlaylistList()
+                .tabItem{
+                    Label("List", systemImage: "list.bullet")
+                }
+                .tag(Tab.list)
+        }
+
     }
 }
```

> ### Add the permission line before you run
>
> **Without this line the app closes when you open a playlist.** iOS only lets an app ask for Apple Music if the app says why.
>
> In Xcode, click the project name, choose the **MusicApp** target and open the **Info** tab. Under **Custom iOS Target Properties**, hover over any row and click **+**. Pick **Privacy - Media Library Usage Description** and type this as the value:
>
> ```text
> This app needs access to Apple Music so it can show the songs from your library.
> ```
>
> If you check out a `-runs` tag, the line is already there.

Checkpoint: `git checkout ep3-step28-runs`

![The Featured screen with category rows](images/ep3-step28.png)

Checkpoint, end of Episode 3: `git checkout ep3-step28-runs`

The `-runs` tags include the launch fix from Episode 2 step 8. If you are typing along, add those lines yourself.

Next: [Episode 4](episode-4.md).
