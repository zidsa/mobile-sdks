# zid_mobile_sdks example

```sh
flutter create --platforms=android,ios .   # the repo does not commit the platform folders
flutter run
```

A release build needs `<uses-permission android:name="android.permission.INTERNET"/>` in `android/app/src/main/AndroidManifest.xml`: `flutter create` adds it to the debug manifest only.

Add `--dart-define=STORE=<store-host>` to run on another store, and `--dart-define=SCRIPTS=false` to run with the scripts bridge off (log `ZidExample: scripts=off`).
