# BOX_FACTORY_FLUTTER

A partial Flutter UI prototype for the customer-facing part of a box factory
app.

## Included in this repository

This snapshot contains the customer login and registration screens, customer
dashboard, product catalog, and order-entry screen, together with the shared
theme and Flutter web bootstrap. Employee, manufacturing, inventory, and
administration screens from the full local project are not included. Native
platform runner projects are also not included.

Authentication and order submission are UI-only; no backend or database is
connected.

## Requirements and setup

Use a Flutter SDK compatible with the Dart constraint in `pubspec.yaml`, then
run:

```shell
flutter pub get
```

To launch the web preview:

```shell
flutter run -d chrome
```

The app opens on the customer sign-in screen. Since authentication is not
connected, choosing **Sign In** opens the sample customer dashboard.
