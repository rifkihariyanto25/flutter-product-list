# Flutter Product List

A Flutter app that shows product names and prices from a Laravel REST API. It is paired with [laravel_tugastigabelas](https://github.com/rifkihariyanto25/laravel_tugastigabelas).

## Features

- Fetches product data over HTTP
- Loading indicator and an empty-data message

## Tech Stack

- Flutter (Dart SDK 3.7)
- `http`

## Getting Started

Prerequisites: Flutter with Dart SDK 3.7 or later, and a running Laravel backend.

Change the API address in the `fetchProduct` function in `lib/main.dart` to match your backend.

```bash
git clone https://github.com/rifkihariyanto25/flutter_tugastigabelas.git
cd flutter_tugastigabelas
flutter pub get
flutter run
```

## Notes

- The app reads the product list from the `list` key, while the backend currently sends it under `data`. Make the two keys match for the data to appear.
