BEACON RUN
Blazium Engine • 2026 End of Year Project

Light eight beacons in any order. Each stop runs a short piece of game code.
The activities are local. The radio, ports and ships tell the story of the year.
They do not connect to streaming services, Steam, a language model or a server.
Your log is held in memory and clears when you restart or choose Replay tour.

PLAY
Windows x64: extract the Windows archive, then double-click Beacon Run.exe.
Browser: extract the review archive, open index.html and choose Play Beacon Run
or Autoplay. The game also runs directly from play.html. Use a current WebGL 2
browser with DecompressionStream support. Landscape works best on a phone.

Click the action button or the island to light the beacon. Drag to orbit.
1–8                   Choose an island
Left / right or A / D Previous / next
E or Enter            Perform or repeat the current action
N                     Open or close the island’s field notes
                      Opening notes pauses autoplay. Use Space to continue.
Space                 Autoplay, pause, resume or replay after the final stop
R                     Return to First Light without clearing the log

Autoplay runs each action and advances every nine seconds. Changing islands
takes you back to manual control. Start at First Light for the full 72 seconds.
To start automatically from PowerShell, run
  & ".\Beacon Run.exe" -- --autoplay

THINGS TO TRY
1. Tune twice on island 1. Pack a signal on 4 to read your chosen channel.
2. On 3, plan a delivery, then change the weather. Walking costs less in a storm.
3. Check the cargo on 6, visit another island, then check it again. Each island
   gets one entry in the SQLite log, even if you repeat its action.
4. Compare the token estimate on 7 at the beginning and end of a fresh tour.

OPEN THE SOURCE
Extract the source zip first. Import project.blazium in Blazium v0.9.198 (4.8).
Get the editor and matching templates at
https://github.com/blazium-games/blazium/releases/tag/v0.9.198
Run the project with F5. The Windows and Web presets need those templates.
Use the stock Blazium build with its native modules enabled.

Open Harbor.tscn and Starwatch.tscn. Try Studio Split or select the scene
root and change Port in the Inspector (0 to 7) to preview each landmark.
BeaconRun.tscn combines the island scene and the overlay.
voyage.gd manages the itinerary, input and autoplay.
logbook.gd runs DotINI, BigNum, GOAP, JSONFile, YAML, SQLite and AI Context.
geometry.gd and island.gd build the 3D scenery. sea.gdshader animates the water.
deck.gd draws the controls, route progress and lighting celebration.

TEST
From the extracted project directory, replace <editor> with the executable.
  <editor> --headless --path . --import
  <editor> --headless --path . --aw-dir=res://tests --aw-junit=results.xml --quit-after 450
The three Autowork tests in tests/test_voyage.gd have 20 assertions.
You can also open the test script in the editor and run it from Autowork.

ART
The islands and animated objects are built from original procedural geometry.
See art/LICENSE.Inter.txt and art/LOGO_LICENSE.txt for the type and logo.
