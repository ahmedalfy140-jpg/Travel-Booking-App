# Travel Booking App

## Run the app

The destinations and hotels APIs use Geoapify. Create a Geoapify API key, then pass it at launch:

```sh
flutter run --dart-define=GEOAPIFY_API_KEY=your_actual_key
```

For a release build, pass the same define to the build command, for example:

```sh
flutter build apk --dart-define=GEOAPIFY_API_KEY=your_actual_key
```

Without the key, API requests stop with a clear missing-key error.
