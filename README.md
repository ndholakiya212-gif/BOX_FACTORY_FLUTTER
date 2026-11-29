# BOX_FACTORY_FLUTTER

A partial Flutter UI prototype for a box factory app.

## Included in this repository

The customer flow includes login and registration, dashboard, product catalog,
and order entry. The repository also contains standalone employee management,
add employee, customer management, internal order creation, invoice preview,
and reports screens,
together with the shared theme and Flutter web bootstrap.

The management, internal order creation, and reporting screens are UI previews
and are not connected to a backend or reachable from the customer flow.
Authentication, registration, and order submission are also UI-only. Native
platform runner projects are not included.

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
