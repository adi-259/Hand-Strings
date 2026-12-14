# Hand Strings

A browser-based virtual harp you can play with hand gestures. Stretch glowing strings by pinching with both hands, then pluck them by moving a finger across them. It uses MediaPipe Hands for tracking and the Web Audio API for sound generation.

## Features

- **Hand tracking:** Track up to two hands through your webcam.
- **Air harp:** Pinch with both hands and move them apart to stretch a string. Release to place it.
- **Gesture-based playing:** Sweep an index finger across a string to pluck it.
- **Procedural audio:** Notes are synthesized in the browser; longer strings produce lower notes.
- **Mouse and touch mode:** Draw and play strings without a webcam.
- **Local assets:** The MediaPipe runtime and model files are bundled in `vendor/`.
- **Keyboard shortcuts:** `U` undo, `C` clear, `M` mute.

## Run locally

A local web server is required. Opening `index.html` directly with `file://` will not work because the browser restricts loading the hand-tracking assets and webcam access.

### Windows

1. Install Python 3 if it is not already installed.
2. Double-click `start.bat`.
3. Open [http://localhost:8000](http://localhost:8000) if it does not open automatically.
4. Select **Start with webcam** and allow camera access, or select **Use mouse / touch instead**.

### macOS / Linux

From the project directory, run:

```bash
python3 -m http.server 8000
```

Then open [http://localhost:8000](http://localhost:8000) in a modern browser.

## How to play

1. Select **Start with webcam**.
2. Show both hands to the camera.
3. Pinch your thumb and index finger on both hands, then pull your hands apart to stretch a string.
4. Release to place the string.
5. Move an index finger across a placed string to pluck it.

In mouse/touch mode, drag to draw a string and sweep across it to play it.

## Project structure

```text
hand-strings/
├── index.html          # Application UI, hand interaction, visuals, and audio
├── start.bat           # Windows local-server launcher
├── README.md           # Project documentation
├── .gitignore          # Common local/editor files to ignore
└── vendor/             # Bundled MediaPipe Hands runtime and model assets
```

## Requirements

- A current version of Chrome or Edge is recommended.
- Webcam mode requires camera permission and a secure context. `http://localhost` is treated as secure by modern browsers.
- Python 3 is needed only for the included local-server launcher or the manual server command.
- Mouse/touch mode does not require camera access.

## Privacy

The app requests webcam access only when you choose webcam mode. The camera stream is processed in the browser; this project does not include code to upload camera footage to a server.

## Troubleshooting

- **Camera unavailable:** Use `http://localhost:8000` or HTTPS, check browser camera permissions, and close other apps that may be using the camera.
- **Hand model fails to load:** Make sure the complete `vendor/` directory is present and run the app through a local web server rather than opening the HTML file directly.
- **Port 8000 is busy:** Run `python -m http.server 8080` (or `python3 -m http.server 8080`) and open `http://localhost:8080`.

## Technology

- HTML, CSS, and JavaScript
- MediaPipe Hands
- Canvas 2D
- Web Audio API
