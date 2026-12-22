# Episode 2: Lists, models and favorites

You turn the single screen into a real app. You add a data model, a JSON file of playlists, a list, a detail screen, and a favorite star. Episode 2 starts from the end of Episode 1 (`git checkout ep1-step19`).

**Before you start.** Read the [main README](../README.md) first. It shows how to clone the repo and open the project in Xcode. The code in this tutorial comes straight from the repo, so your code should match it line for line.

**How to use this page.** Each step has the code to add and a checkpoint. A checkpoint is a git tag. If your app does not match, run the checkpoint command and compare your files with the repo.

**About the pictures.** The phone screenshots were taken in the iOS Simulator. Xcode editor screenshots are not included. Code blocks show exactly what to type there instead.

## Part A: organize the project and load the data

### Step 1: Sort the files into folders

In Xcode, make three groups (folders): **Helper**, **Views** and **Resources**. Drag `CircleImage.swift` into Helper. Drag `ContentView.swift` into Views. Add the first playlist image and name it `Playlist1`. Add `Playlist.JSON` to Resources (copy it from the repo).

Move **CircleImage.swift** into **Helper/CircleImage.swift**. The code inside stays the same.

Move **ContentView.swift** into **Views/ContentView.swift**, then change it like this. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -10,5 +10,5 @@ struct ContentView: View {
         VStack{
             
-            Image("DanielPlaylistGoodVibes")
+            Image("Playlist1")
                 .resizable()
                 .scaledToFit()
```

Checkpoint: `git checkout ep2-step07`

![The detail screen using the Playlist1 header image](images/ep2-step07.png)

### Step 2: Create the playlist model

Make a **Model** group. The model describes one playlist. Each property matches a key in the JSON file.

Create **Model/Playlist.swift** and paste this in:

```swift
//
//  Playlist.swift


import Foundation
import SwiftUI


struct PlaylistSt: Hashable, Codable {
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
```

Checkpoint: `git checkout ep2-step09`

### Step 3: Load the data and add the row view

`ModelData` reads the JSON file. `PlaylistRow` is one line in the list. In Resources, replace `Playlist.JSON` with `PlaylistData.JSON` (copy it from the repo) and add the Playlist2 to Playlist5 artwork.

Create **Model/ModelData.swift** and paste this in:

```swift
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
```

Create **Views/PlaylistRow.swift** and paste this in:

```swift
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
```

Checkpoint: `git checkout ep2-step11`

### Step 4: Show every playlist in a list

Add the rest of the artwork and the profile photos from the repo. The list view needs `Identifiable` on the model so SwiftUI can tell rows apart. The screen still shows the detail view, because `ContentView` has not changed yet.

Change **Model/Playlist.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -7,5 +7,5 @@ import SwiftUI
 
 
-struct PlaylistSt: Hashable, Codable {
+struct PlaylistSt: Hashable, Codable, Identifiable {
     var id: Int
     var name: String
```

Create **Views/PlaylistList.swift** and paste this in:

```swift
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
```

Checkpoint: `git checkout ep2-step13`

![The app still showing the detail screen](images/ep2-step13.png)

### Step 5: A checkpoint with no code change

`ep2-step15` has the same code as step 13. Only project settings differ. Nothing to type here.

Checkpoint: `git checkout ep2-step15`

## Part B: navigation, favorites and the detail screen

### Step 6: Build the detail screen and navigate to it

Add `AlbumGeneric` and `PlaylistDetail`. Change `CircleImage` so it takes an image. Then update `ContentView` and `PlaylistList` so tapping a row opens the detail screen.

Create **Helper/AlbumGeneric.swift** and paste this in:

```swift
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
```

Change **Helper/CircleImage.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -6,4 +6,7 @@ import SwiftUI
 
 struct CircleImage: View{
+    
+    var image: Image
+    
     var body: some View {
         Image("DanielPic")
@@ -21,4 +24,3 @@ struct CircleImage: View{
 
 #Preview {
-    CircleImage()
-}
+    CircleImage(image: Image("DanielPic"))}
```

Replace everything in **Views/ContentView.swift** with this:

```swift
//
//  ContentView.swift
//  BGC App
//
//

import SwiftUI

struct ContentView: View {
    var body: some View{
        PlaylistList()
    }
}
    #Preview{
        ContentView()
            .environment(ModelData())
    }
```

Create **Views/PlaylistDetail.swift** and paste this in:

```swift
//
//  PlaylistDetail.swift
//  EP2-19
//

import SwiftUI

struct PlaylistDetail: View {
    
    
    @Environment(ModelData.self) var modelData
    
    var playlist: PlaylistSt
    
    var playlistIndex: Int {
        modelData.playlists.firstIndex(where: { $0.id == playlist.id})!
    }
    
    var body: some View {
        
        @Bindable var modelData = modelData
        
                
                VStack(alignment: .leading){
                    
                    AlbumGeneric(album: playlist.album)
                        .album.resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                    
                    CircleImage(image: playlist.image)
                        .offset(x: 60, y: -160)
                        .padding(.bottom, -160)
                    
                    // Spacer(minLength: 0)
                    
                    HStack {
                        Text(playlist.name)
                            .font(.title)
                        
                    }
                    
                    HStack {
                        Text(playlist.mood)
                        
                        Spacer()
                        
                        Text(playlist.creator)
                        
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
                    
                }
            .padding()
        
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

Change **Views/PlaylistList.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -8,6 +8,14 @@ struct PlaylistList: View {
     
     var body: some View {
-        List(playlistsArray) {playlist in
-            PlaylistRow(playlist: playlist)
+        NavigationStack {
+            List(playlistsArray) {playlist in
+                NavigationLink {
+                    PlaylistDetail(playlist: playlist)
+                }
+                label: {
+                    PlaylistRow(playlist: playlist)
+                }
+
+            }
         }
     }
```

Checkpoint: `git checkout ep2-step19`

![The playlist list on the first screen](images/ep2-step19.png)

### Step 7: Add the Show Favorites filter (this checkpoint does not build)

This step adds the favorites filter. **Heads up:** this checkpoint does not build yet. `PlaylistList` uses `modelData` but the line that creates it comes in step 8. If you follow along live, Xcode shows the error `cannot find modelData in scope`. That is expected.

Change **Helper/CircleImage.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -1,14 +1,10 @@
-//
-//  CircleImage.swift
-//
-
 import SwiftUI
 
-struct CircleImage: View{
+struct CircleImage: View {
     
     var image: Image
     
     var body: some View {
-        Image("DanielPic")
+        image
             .resizable()
             .frame(width: 250, height: 250, alignment: .center)
@@ -18,5 +14,6 @@ struct CircleImage: View{
                 Circle().stroke(.black, lineWidth: 4)
                 .shadow(radius: 7)
-           }
+            }
+            
 
     }
@@ -24,3 +21,4 @@ struct CircleImage: View{
 
 #Preview {
-    CircleImage(image: Image("DanielPic"))}
+    CircleImage(image: Image("DanielPic"))
+}
```

Replace everything in **Views/PlaylistList.swift** with this:

```swift
//
//  PlaylistList.swift
//

import SwiftUI

struct PlaylistList: View {
    

    
    @State private var showFavoritesOnly = false
    
    var filteredPlaylists: [PlaylistSt] {
        modelData.playlists.filter { playlist in
            (!showFavoritesOnly || playlist.isFavorite)
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                
                ForEach(filteredPlaylists) { playlist in
                    NavigationLink {
                        PlaylistDetail(playlist: playlist)
                    }
                    label: {
                        PlaylistRow(playlist: playlist)
                    }
                    
                }
            }
            .animation(.default, value: filteredPlaylists)
            .navigationTitle("Playlists")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showFavoritesOnly.toggle()
                    }){
                        
                        Text(showFavoritesOnly ? "Show All" : "Show Favorites")
                        }
                    }
                }
            }
        }
}

#Preview {
    PlaylistList()
        .environment(ModelData())
}
```

Change **Views/PlaylistRow.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -18,4 +18,8 @@ struct PlaylistRow: View {
             Spacer()
             
+            if playlist.isFavorite{
+                Image(systemName: "star.fill")
+                    .foregroundStyle(.yellow)
+            }
 
         }
```

Checkpoint: `git checkout ep2-step22`

### Step 8: Add the missing modelData line

This one line fixes the error from step 7. The project builds again.

Change **Views/PlaylistList.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -7,5 +7,5 @@ import SwiftUI
 struct PlaylistList: View {
     
-
+    @Environment(ModelData.self) var modelData
     
     @State private var showFavoritesOnly = false
```

Checkpoint: `git checkout ep2-step23-runs`

![The Playlists screen with yellow stars and a Show Favorites button](images/ep2-step23.png)

> ### Fix: the video skips this
>
> **The app crashes when you run it from this step on.** The video never adds three lines to your app file, so Xcode Previews work but the Simulator stops with `No Observable object of type ModelData found`. Add the lines below now. Every later step, and Episodes 3 and 4, need them.
>
> Open **MusicApp.swift** (the file with `@main`, next to `ContentView.swift`). Add the `@State` line inside the struct, above `var body`, and add `.environment(modelData)` under `ContentView()`:
>
> ```swift
> @main
> struct EP328: App {
>     @State private var modelData = ModelData()      // line 1: add this
>
>     var body: some Scene {
>         WindowGroup {
>             ContentView()
>                 .environment(modelData)             // line 2: add this
>         }
>     }
> }
> ```
>
> Your struct name may differ from `EP328`. In Episode 2 your struct is called `EP1Only`. Leave your own name and add only the two marked lines. If you check out a `-runs` tag, the lines are already there. The screenshots in this tutorial were taken with these lines added. See [Known issues](../README.md#known-issues).

### Step 9: Add the favorite button

The star on the detail screen lets you mark a playlist as a favorite.

Create **Helper/FavoriteButton.swift** and paste this in:

```swift
//
//  FavoriteButton.swift
//

import SwiftUI

struct FavoriteButton: View {
    @Binding var isSet: Bool
    
    var body: some View {
        Button{
            isSet.toggle()
        }
        label: {
            Label("Toggle Favorite", systemImage: isSet ? "star.fill" : "star")
                .labelStyle(.iconOnly)
                .foregroundStyle(isSet ? .yellow : .gray)
        }
    }
}

#Preview {
    FavoriteButton(isSet: .constant(true))
}
```

Change **Views/PlaylistDetail.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -39,4 +39,6 @@ struct PlaylistDetail: View {
                             .font(.title)
                         
+                        FavoriteButton(isSet: $modelData.playlists[playlistIndex].isFavorite)
+                        
                     }
                     
```

Checkpoint: `git checkout ep2-step26-runs`

![The Playlists screen with favorite stars](images/ep2-step26.png)

Checkpoint, end of Episode 2: `git checkout ep2-step26-runs`

Next: [Episode 3](episode-3.md).
