# Episode 1: Intro to Swift Playgrounds and Xcode

You build the first screen of the app. It shows one playlist with a round profile photo. By the end you have a screen with a header image, a circle photo, a title, and some text.

**Before you start.** Read the [main README](../README.md) first. It shows how to clone the repo and open the project in Xcode. The code in this tutorial comes straight from the repo, so your code should match it line for line.

**How to use this page.** Each step has the code to add and a checkpoint. A checkpoint is a git tag. If your app does not match, run the checkpoint command and compare your files with the repo.

**About the pictures.** The phone screenshots were taken in the iOS Simulator. Xcode editor screenshots are not included. Code blocks show exactly what to type there instead.

## Part A: set up the project and the circle photo

### Step 1: Make a new project

1. Open Xcode.
2. Choose **File > New > Project**.
3. Pick **iOS**, then **App**, then click **Next**.
4. Set **Product Name** to `MusicApp`. Set **Interface** to **SwiftUI** and **Language** to **Swift**.
5. Click **Next**, pick a folder, and click **Create**.

Xcode makes `MusicApp.swift` and `ContentView.swift` for you. Leave `MusicApp.swift` alone.

### Step 2: Add the photo to the asset catalog

1. Click `Assets.xcassets` in the left sidebar.
2. Drag in the profile photo. In the repo it is at `MusicApp/MusicApp/Assets.xcassets/DanielPic.imageset`.
3. Name the image set `DanielPic`.

### Step 3: Write the title text

Now add the code. First the circle image view, then the text in `ContentView`. The photo is not on screen yet. Only the text shows. That is correct at this point.

Create **CircleImage.swift** and paste this in:

```swift
//
//  CircleImage.swift
//

import SwiftUI

struct CircleImage: View{
    var body: some View {
        Image("DanielPic")
            .resizable()
            .frame(width: 250, height: 250, alignment: .center)
            .scaledToFit()
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.black, lineWidth: 4)
                .shadow(radius: 7)
           }

    }
}

#Preview {
    CircleImage()
}
```

Create **ContentView.swift** and paste this in:

```swift
//
//  ContentView.swift
//
//

import SwiftUI

struct ContentView: View {
    var body: some View {
            
            VStack(alignment: .leading){
                
                Text("Daniel's Playlist")
                    .font(.title)
                HStack{
                    Text("Mood: Good Vibes")
                        .font(.subheadline)
                    Spacer()
                    Text("By: Daniel")
                        .font(.subheadline)
                }
                
                
            }
            .padding()
            
            Spacer()
    }
}

#Preview {
    ContentView()
}
```

Checkpoint: `git checkout ep1-step16`

![The app showing Daniel's Playlist title text only](images/ep1-step16.png)

## Part B: build the full detail screen

### Step 4: Add the header image, the circle photo and more text

Add the header image `DanielPlaylistGoodVibes` to your asset catalog the same way you added `DanielPic`. Then change `ContentView`.

Change **ContentView.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -8,4 +8,15 @@ import SwiftUI
 struct ContentView: View {
     var body: some View {
+        VStack{
+            
+            Image("DanielPlaylistGoodVibes")
+                .resizable()
+                .scaledToFit()
+                .frame(maxWidth: .infinity)
+            
+            CircleImage()
+                .offset(y: -160)
+                .padding(.bottom, -160)
+            
             
             VStack(alignment: .leading){
@@ -21,4 +32,15 @@ struct ContentView: View {
                 }
                 
+                Divider()
+                
+                Text("About the Playlist")
+                    .font(.title2)
+                Text("Playlist description goes here!")
+                    .font(.subheadline)
+                
+                Divider()
+                
+                Text("Songs")
+                    .font(.title2)
                 
             }
@@ -26,4 +48,5 @@ struct ContentView: View {
             
             Spacer()
+        }
     }
 }
```

Checkpoint, end of Episode 1: `git checkout ep1-step19`

![Playlist detail screen with header image and circle photo](images/ep1-step19.png)

Run the app with the play button (or **Cmd+R**). You should see the title and the Good Vibes label. The sections "About the Playlist" and "Songs" sit below it.

Next: [Episode 2](episode-2.md). It starts from this same checkpoint.
