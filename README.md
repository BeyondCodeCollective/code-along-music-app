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

Every tag below builds, and the app launches and stays open in the iOS Simulator. A GitHub Actions check proves it each time (see the **Checkpoints** workflow in the Actions tab).

| Episode | Tag | What the code does | Works? |
| --- | --- | --- | --- |
| 1 | `ep1-step16` | Title text and the circle photo view | Yes |
| 1 | `ep1-step19` | **End of Episode 1.** Full detail screen | Yes |
| 2 | `ep2-step07` | **Start of Episode 2.** Files sorted into folders, JSON added | Yes |
| 2 | `ep2-step09` | Playlist model | Yes |
| 2 | `ep2-step11` | ModelData and PlaylistRow | Yes |
| 2 | `ep2-step13` | PlaylistList and all artwork | Yes |
| 2 | `ep2-step15` | Same code as step 13 | Yes |
| 2 | `ep2-step19` | Detail screen and navigation | Yes |
| 2 | `ep2-step23-runs` | Favorites filter and the `modelData` line | Yes |
| 2 | `ep2-step26-runs` | **End of Episode 2.** Favorite button | Yes |
| 3 | `ep3-step28-runs` | **End of Episode 3.** Categories and app icon | Yes |
| 4 | `ep4-step05-runs` | Folder named BUG1. Same code as `ep3-step28-runs` | Yes |
| 4 | `ep4-step06-runs` | Folder named BUG2. Same code as `ep3-step28-runs` | Yes |
| 4 | `ep4-final-runs` | **End of Episode 4.** Finished app | Yes |

Handy aliases: `ep1-end` and `ep2-start` both point at `ep1-step19`, the end of Episode 1. `ep2-end-runs`, `ep3-end-runs` and `ep4-end-runs` point at the end of Episodes 2, 3 and 4, which is also where the next episode starts. There is no `ep1-start` tag, because Episode 1 starts from an empty Xcode project (see the Episode 1 tutorial).

The step number is the number in the original folder name, such as `EP2-13`. It counts the clips the hosts recorded in that episode.

### As filmed

The `-runs` tags are the original checkpoints plus three lines in `MusicApp.swift` that the videos skip (see [Known issues](#known-issues)). The untouched originals are still here under their old names: `ep2-step23`, `ep2-step26`, `ep3-step28`, `ep4-step05`, `ep4-step06` and `ep4-final`. They build, but the app closes right after launch. Two more originals are mid-lesson snapshots where the hosts had not finished typing, so they do not build: `ep2-step22` and `ep3-step13`. Use them only to compare against your own code.

## Written tutorial

The tutorial has numbered steps, the exact code, and Simulator screenshots.

- [Episode 1](tutorial/episode-1.md)
- [Episode 2](tutorial/episode-2.md)
- [Episode 3](tutorial/episode-3.md)
- [Episode 4](tutorial/episode-4.md)

Prefer one file to print or read offline? [Download the full tutorial as a PDF](tutorial/code-along-tutorial.pdf) (episodes 1 to 4, 54 pages).

## Known issues

- **The videos skip three lines in `MusicApp.swift`.** Without them the app closes at launch with `No Observable object of type ModelData found`, from Episode 2 step 23 on. Xcode Previews still work. The `-runs` tags already have the lines. If you are typing along, add them yourself in `MusicApp/MusicApp/MusicApp.swift`: the `@State` line inside the struct above `var body`, and `.environment(modelData)` under `ContentView()`:

  ```swift
  @State private var modelData = ModelData()
  // and inside WindowGroup:
  ContentView()
      .environment(modelData)
  ```

  Step by step: [Episode 2, Step 8](tutorial/episode-2.md#step-8-add-the-missing-modeldata-line). To see exactly what changed, run `git diff ep4-final ep4-final-runs`.
- **Two original checkpoints do not build.** `ep2-step22` and `ep3-step13` are mid-lesson. The next checkpoint fixes each one.
- **The signing team is blank.** The original files had a personal Apple developer team ID. It is removed. Pick your own team in Xcode if you run on a device.

## How this repo was made

The code comes from the course files shared by the instructional designer. Each checkpoint is one commit on `main`, in order. For a clean history, the project in every commit is renamed to `MusicApp`. Only names changed. The original folders had names like `EP2-13` and `CODE ALONG FINAL`, which would make every diff show a rename. The Swift code is untouched, apart from the three-line fix in each `-runs` tag.

Removed from the originals: `.DS_Store`, `xcuserdata`, `DerivedData`, `__MACOSX`, the Apple team ID, and a personal username in stale file paths.

## Notes for the course owner

- There is no license file. The project includes profile photos of people and playlist artwork that looks like frames taken from the videos. Check permission and add a license before making the repo public.
- The older zip files in the shared folder (`EP1Only`, `Episode 2 - COMPRESSED`, `EP3`, and the "With Updates" copies) use an earlier version of the app named "BGC App". They are not used here. The numbered `FINAL CODE` folders are.
