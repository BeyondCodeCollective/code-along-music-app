# Code Along: Build a Music App

This repo has the code and a written tutorial for the Code Along video series from Beyond Code Collective. You build a community music app in Xcode on a Mac. The videos are on [learn.wearebcc.org](https://learn.wearebcc.org/library/code-along-music/part-1). There are four parts, and each part has one episode of code.

Every checkpoint in the series is saved here as a **git tag**. If the video and your code do not match, check out the tag and compare.

## What you need

- A Mac with Xcode installed. The project targets iOS 26.2 or newer.
- Git. It comes with Xcode's command line tools.

## Get the code

1. Open Terminal and clone the repo:

   ```
   git clone https://github.com/BeyondCodeCollective/code-along-music-app.git
   cd code-along-music-app
   ```

2. Pick a checkpoint. For example, the end of Episode 1:

   ```
   git checkout ep1-step19
   ```

3. Open the project in Xcode:

   ```
   open MusicApp/MusicApp.xcodeproj
   ```

4. In Xcode, click the project name, then **Signing & Capabilities**. Choose your own **Team** (your Apple ID works) if you want to run on a real iPhone. You do not need a team to run in the Simulator.
5. Press **Cmd+R** to run.

To see what changed between two checkpoints, run `git diff ep2-step07 ep2-step09`. On GitHub, open the **Compare** page and pick the two tags.

To get back to the newest code, run `git checkout main`.

## Checkpoints

Each episode starts where the last one ended. So the end tag of one episode is the start tag of the next.

| Episode | Tag | What the code does | Builds? |
| --- | --- | --- | --- |
| 1 | `ep1-step16` | Title text and the circle photo view | Yes |
| 1 | `ep1-step19` | **End of Episode 1.** Full detail screen. | Yes |
| 2 | `ep2-step07` | **Start of Episode 2.** Files sorted into folders, JSON added | Yes |
| 2 | `ep2-step09` | Playlist model | Yes |
| 2 | `ep2-step11` | ModelData and PlaylistRow | Yes |
| 2 | `ep2-step13` | PlaylistList and all artwork | Yes |
| 2 | `ep2-step15` | Same code as step 13 | Yes |
| 2 | `ep2-step19` | Detail screen and navigation | Yes |
| 2 | `ep2-step22` | Favorites filter, half done | **No** |
| 2 | `ep2-step23` | Missing `modelData` line added | Builds, crashes at launch. [Fix](#known-issues) |
| 2 | `ep2-step26` | **End of Episode 2.** Favorite button | Builds, crashes at launch. [Fix](#known-issues) |
| 3 | `ep3-step13` | Home screen and song list, half done | **No** |
| 3 | `ep3-step28` | **End of Episode 3.** Categories and app icon | Builds, crashes at launch. [Fix](#known-issues) |
| 4 | `ep4-step05` | Folder named BUG1. Same code as `ep3-step28` | Builds, crashes at launch. [Fix](#known-issues) |
| 4 | `ep4-step06` | Folder named BUG2. Same code as `ep3-step28` | Builds, crashes at launch. [Fix](#known-issues) |
| 4 | `ep4-final` | **End of Episode 4.** Finished app | Builds, crashes at launch. [Fix](#known-issues) |
| 4 | `ep4-final-runs` | `ep4-final` plus a three-line fix so the app launches | Yes, launches. Use this one if the app crashes |

Handy aliases: `ep1-end`, `ep2-start`, `ep2-end`, `ep3-start`, `ep3-end`, `ep4-start` and `ep4-end` point at the bold checkpoints above. There is no `ep1-start` tag, because Episode 1 starts from an empty Xcode project (see the Episode 1 tutorial).

The step number is the number in the original folder name, such as `EP2-13`. It counts the clips the hosts recorded in that episode.

"Builds" means `xcodebuild` finished without errors for the iOS Simulator. The two checkpoints that do not build are mid-lesson snapshots where the hosts had not finished typing. They are left as they were.

## Written tutorial

The tutorial has numbered steps, the exact code, and Simulator screenshots.

- [Episode 1](tutorial/episode-1.md)
- [Episode 2](tutorial/episode-2.md)
- [Episode 3](tutorial/episode-3.md)
- [Episode 4](tutorial/episode-4.md)

Prefer one file to print or read offline? [Download the full tutorial as a PDF](tutorial/code-along-tutorial.pdf) (episodes 1 to 4, 54 pages).

## Known issues

- **The app crashes at launch from `ep2-step23` on.** The video skips three lines in `MusicApp.swift`, so the app never creates `ModelData`. The crash says `No Observable object of type ModelData found`. Xcode Previews still work.

  Crashing checkpoints: `ep2-step23`, `ep2-step26` (`ep2-end`), `ep3-step28` (`ep3-end`), `ep4-step05`, `ep4-step06`, `ep4-final`. Checkpoints before `ep2-step23` run fine, and `ep4-final-runs` already has the fix.

  **The fix** goes in `MusicApp/MusicApp/MusicApp.swift`. Add the `@State` line inside the struct above `var body`, and `.environment(modelData)` under `ContentView()`:

  ```swift
  @State private var modelData = ModelData()
  // and inside WindowGroup:
  ContentView()
      .environment(modelData)
  ```

  Step by step: [Episode 2, Step 8](tutorial/episode-2.md#step-8-add-the-missing-modeldata-line). To see it in the repo, run `git diff ep4-final ep4-final-runs`.

- **Two checkpoints do not build.** `ep2-step22` and `ep3-step13` are mid-lesson. The next checkpoint fixes each one.
- **The signing team is blank.** The original files had a personal Apple developer team ID. It is removed. Pick your own team in Xcode if you run on a device.

## How this repo was made

The code comes from the course files shared by the instructional designer. Each checkpoint is one commit on `main`, in order. For a clean history, the project in every commit is renamed to `MusicApp`. Only names changed. The original folders had names like `EP2-13` and `CODE ALONG FINAL`, which would make every diff show a rename. The Swift code is untouched, apart from the separate `ep4-final-runs` commit.

Removed from the originals: `.DS_Store`, `xcuserdata`, `DerivedData`, `__MACOSX`, the Apple team ID, and a personal username in stale file paths.

## Notes for the course owner

- There is no license file. The project includes profile photos of people and playlist artwork that looks like frames taken from the videos. Check permission and add a license before making the repo public.
- The older zip files in the shared folder (`EP1Only`, `Episode 2 - COMPRESSED`, `EP3`, and the "With Updates" copies) use an earlier version of the app named "BGC App". They are not used here. The numbered `FINAL CODE` folders are.
