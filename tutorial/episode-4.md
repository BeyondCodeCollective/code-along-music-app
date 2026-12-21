# Episode 4: Finishing the app

Episode 4 is the polish episode. Most of the code is already in place. The checkpoint folders for this episode have almost no code changes.

> **Reminder:** if the app crashes at launch, add the three lines from [Episode 2, Step 8 (Fix: the video skips this)](episode-2.md#step-8-add-the-missing-modeldata-line).

**Before you start.** Read the [main README](../README.md) first. It shows how to clone the repo and open the project in Xcode. The code in this tutorial comes straight from the repo, so your code should match it line for line.

**How to use this page.** Each step has the code to add and a checkpoint. A checkpoint is a git tag. If your app does not match, run the checkpoint command and compare your files with the repo.

**About the pictures.** The phone screenshots were taken in the iOS Simulator. Xcode editor screenshots are not included. Code blocks show exactly what to type there instead.

### Step 1: Start from the end of Episode 3

Run `git checkout ep3-step28-runs`. The two checkpoints `ep4-step05-runs` (folder name BUG1) and `ep4-step06-runs` (folder name BUG2) hold the same code as this one. Only project metadata differs. I found no bug in these files, so the on-camera bug may be in a step that is not in the folders. This is a question for Caeley.

### Step 2: Final app

The final checkpoint adds one comment line to `CategoryRow.swift`. That is the whole code change.

Change **Views/CategoryRow.swift**. Lines that start with `-` come out. Lines that start with `+` go in.

```diff
@@ -6,4 +6,5 @@ import SwiftUI
 
 struct CategoryRow: View {
+   // var playlist: PlaylistStruct
     
     var categoryName: String
```

Checkpoint: `git checkout ep4-final-runs`

Checkpoint, end of Episode 4: `git checkout ep4-final-runs`

### Step 3: Make the app launch

The original `ep4-final` closes at launch, like the checkpoints since Episode 2 step 8. The `-runs` tags above already have the three-line fix. If you are typing along, add the code from Episode 2 step 8 yourself.

![The finished Featured screen](images/ep4-final.png)

You are done. The finished app has a Featured tab with rows by mood, a List tab with favorite stars, and a detail screen for each playlist.
