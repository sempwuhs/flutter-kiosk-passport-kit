# Passport Kiosk Self-Service Check sample for Flutter Dart

> Confirm a traveller at a self-service passport kiosk.

**Engine:** Flutter plugin, on device  
**Deployment:** Offline on device  
**Language:** Dart  
**SDK repo:** [Face-Recognition-SDK-Flutter](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter)

## About the use case

Kiosks need a live face match and a document read. Show the result on screen and hand off to staff on failure.

## Files

- `lib/main.dart`
- `lib/checker.dart`
- `pubspec.yaml`

## Run it

1. Run `flutter pub get`.
2. Point the `face_recognition_sdk` path dependency at the plugin.
3. Run `flutter run` on an Android or iOS device.

## How it works

```
Camera  ->  App (Dart)  ->  FaceOnLive engine on device  ->  decision
```

The SDK does the biometric work on-premise. This project only moves data between the screen and the SDK and turns the result into a decision.

## Troubleshooting

- **Activation fails.** Licenses are bound to the app ID or bundle ID. Check that the key was issued for this app.
- **UI freezes.** Run engine calls on a background thread, never the main thread.

## Notes

Keep your license key out of commits. If you improve the glue code, a pull request is welcome.
