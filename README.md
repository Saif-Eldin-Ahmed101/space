# Explore The Universe (Flutter)

A self-contained Flutter implementation of the supplied UI task.

## Included screens
1. **Welcome screen** – dark space background, app title, and Explore button.
2. **Planet explorer** – horizontally swipeable planets, previous/next controls, selected planet name, and details action.
3. **Planet details** – layered image-style header, planet title/subtitle, large planet illustration, About section, and previous/next planet navigation.

## Run
```bash
flutter pub get
flutter run
```

## Notes
- No third-party packages or external image downloads are required.
- Planet artwork is drawn locally with Flutter gradients and custom painting, so the UI works offline.
- The layout is responsive and uses safe areas and scroll views for smaller screens.
- The task image mentions a 3D planet package. This version uses a locally rendered spherical illustration to keep the project dependency-free; it can later be replaced by a real 3D model if GLB assets are supplied.
