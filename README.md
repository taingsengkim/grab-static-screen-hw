# grab

A Flutter project for the static Grab mobile app prototype.

## Run locally

```sh
flutter pub get
flutter run -d chrome
```

On Android or iOS, use `flutter devices` to find a configured device or simulator. iOS builds require macOS and Xcode.

## Project structure

```text
lib/
  main.dart                      Flutter entry point
  app/                           App setup and shared colors
  features/
    home/presentation/
      screens/                   Grab home screen
      widgets/                   Header, services, shortcuts, offers, navigation
    counter_demo/presentation/   Isolated counter and theme demo
assets/images/home/              Home screen photography
test/features/                   Widget tests grouped by feature
```

## Verify

```sh
flutter analyze
flutter test
```
