# Currency Exchanger

A Flutter currency converter organized around a conversion controller, a rates service and a currency conversion page.

## Features

- Fetch and model exchange-rate data from a remote service
- Select source and target currencies, swap them and enter an amount
- Calculate conversions and manage screen state
- SharedPreferences dependency for local preferences

## Technology stack

Flutter · Dart · Provider · http · SharedPreferences · intl

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](pubspec.yaml) (Dart constraint: `^3.9.0-100.2.beta`).
- A supported device/emulator and the required platform development tools.
- Review the rate provider configuration in `lib/services/rates_service.dart` and use a permitted endpoint. Real-time rates depend on network availability; this is not a payment or trading service.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/currency_exchanger.git
cd currency_exchanger
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
flutter test
```

## Code overview

- [`lib/pages/converter_page.dart`](lib/pages/converter_page.dart)
- [`lib/controllers/converter_controller.dart`](lib/controllers/converter_controller.dart)
- [`lib/services/rates_service.dart`](lib/services/rates_service.dart)
- [`lib/models/rates_response.dart`](lib/models/rates_response.dart)

## Project status

The repository contains the source code and application scaffold. Validate configuration, target-device behavior and any external services before deployment.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
