# Hand Strings

A webcam "air harp", recreated from the demo video. Runs fully in the browser (MediaPipe Hands + Canvas + Web Audio). No install, no uploads.

## Run
    cd hand-strings
    python3 -m http.server 8000
Open http://localhost:8000 in Chrome/Edge and click **Start with webcam** (the camera needs localhost or https).

## Use
- Pinch thumb + index on BOTH hands and pull apart: a dashed string stretches between them.
- Release a hand: the string is placed and stays.
- Poke/sweep an index finger (non-pinching hand) across a string: it vibrates, sparks, and plays a note.
- Longer string = lower note (pentatonic scale, Karplus-Strong plucked-string synth).
- Keys: U undo, C clear, M mute. "Use mouse / touch" mode works without a camera.

## Files
- index.html - the whole app
- vendor/ - MediaPipe Hands runtime and models (bundled so it works offline)

## Windows quick start
Double-click `start.bat` (needs Python installed). It starts the server and opens the page.
Opening index.html directly (file://) will NOT work: the browser blocks loading the hand model.
Alternative: in VS Code, install "Live Server", right-click index.html, "Open with Live Server".
