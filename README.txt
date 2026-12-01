Prosopix AI — find a person in a large photo archive (offline, private)
=====================================================================

WHAT IT DOES
  Point it at a folder of photos, pick 1-5 photos of a person, and it finds
  every photo that person appears in. Results are split into "Solo" (the
  person is alone) and "Group" (other people are also in the photo).
  Everything runs on your PC. Nothing is uploaded.

WINDOWS REQUIREMENTS
  - Windows 10 or 11, 64-bit
  - A DirectX 12 GPU (Intel, AMD or NVIDIA) for fast searching
  - No GPU? It still works, automatically using the CPU (much slower).
  - No Python, no internet and no installation of anything else is needed.

HOW TO INSTALL
  1. Extract this ZIP to a folder (for example Downloads or the Desktop).
  2. Double-click  "Install Prosopix AI.bat".
  3. Prosopix AI starts and a "Prosopix AI" shortcut is added to the Desktop
     and the Start Menu.

  Prefer no install? Just open the "Prosopix AI" folder and run Prosopix AI.exe.

FIRST USE
  1. Choose 1-5 clear, front-facing photos of the person.
  2. Choose the archive folder (sub-folders are included).
  3. Choose where the index and results should be stored.
     (Default: C:\Users\<you>\Prosopix AI Results)
  4. Click "Build / update index". Do this once per archive; later runs only
     process new or changed photos, and you can Stop and resume.
  5. Click "Find person", adjust the strictness slider, then Export.

  Export only COPIES matching originals into Solo\ and Group\. Your photos
  are never moved or deleted.

IF WINDOWS SHOWS A BLUE "UNKNOWN PUBLISHER" WARNING
  The app is not code-signed. Click "More info" -> "Run anyway".
  You can also verify it yourself: the app makes no network connections and
  the model files are included in this folder.

IF SOMETHING GOES WRONG
  A log is written to:  %LOCALAPPDATA%\Prosopix AI\prosopix.log
  The Activity log tab inside the app also shows what happened.

TECH NOTE
  The face model (InsightFace buffalo_l: detection + recognition) is bundled
  in Prosopix AI\_internal\models, so first launch works fully offline.
