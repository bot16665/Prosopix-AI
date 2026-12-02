Prosopix AI: find a person in a large photo archive, offline and private
========================================================================

## WHAT IT DOES
  Point it at a folder of photos, pick 1-5 photos of a person, and it finds
  every photo that person appears in. Results are split into "Solo" (the
  person is alone) and "Group" (other people are in the photo too).
  Everything runs on your PC. Nothing is uploaded.

## WINDOWS REQUIREMENTS
  - Windows 10 or 11, 64-bit
  - A DirectX 12 GPU (Intel, AMD or NVIDIA) for fast searching
  - No GPU? It falls back to the CPU automatically, but searching is much slower.
  - Nothing else to install. It needs no Python and no internet connection.

## HOW TO INSTALL
  1. Extract the ZIP to a folder (Downloads or the Desktop both work).
  2. Double-click "Install Prosopix AI.bat".
  3. Prosopix AI starts, and a "Prosopix AI" shortcut is added to the Desktop
     and the Start Menu.

  Prefer not to install? Open the "Prosopix AI" folder and run Prosopix AI.exe.

## FIRST USE
  1. Choose 1-5 clear, front-facing photos of the person.
  2. Choose the archive folder. Sub-folders are included.
  3. Choose where the index and results are stored.
     (Default: C:\Users\<you>\Prosopix AI Results)
  4. Click "Build / update index". Run this once per archive. Later runs
     process only new or changed photos, and you can Stop and resume.
  5. Click "Find person", set the strictness slider, then Export.

  Export copies the matching originals into Solo\ and Group\. Your photos
  are never moved or deleted.

IF WINDOWS SHOWS A BLUE "UNKNOWN PUBLISHER" WARNING
  The app is not code-signed. Click "More info", then "Run anyway".
  You can check the claims yourself: the app makes no network connections,
  and the model files are included in this folder.

IF SOMETHING GOES WRONG
  The log file is at: %LOCALAPPDATA%\Prosopix AI\prosopix.log
  The Activity log tab inside the app shows the same events.

## TECH NOTE
  The face model (InsightFace buffalo_l, for detection and recognition) is
  bundled in Prosopix AI\_internal\models, so the first launch works fully
  offline.
