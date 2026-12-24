# Flutter Product List

A Flutter app that shows product names and prices from a Laravel REST API. It is paired with [laravel-product-api](https://github.com/rifkihariyanto25/laravel-product-api).

## Features

- Product list with photo, name, and price in rupiah
- Search by name
- Product detail with description
- Pull to refresh
- Loading, empty, and error states with a retry button

## Tech Stack

- Flutter (Dart SDK 3.7)
- `http`

## Getting Started

Prerequisites: Flutter with Dart SDK 3.7 or later, and a running [laravel-product-api](https://github.com/rifkihariyanto25/laravel-product-api).

```bash
git clone https://github.com/rifkihariyanto25/flutter-product-list.git
cd flutter-product-list
flutter pub get
flutter run
```

The default API address is `http://10.0.2.2:8000` on the Android emulator and `http://localhost:8000` elsewhere. On a physical phone, start the backend with `php artisan serve --host=0.0.0.0` and pass your computer's address:

```bash
flutter run --dart-define=API_URL=http://192.168.1.10:8000
```

Product photos need `php artisan storage:link` on the backend. In a web build, the browser may block photos because of CORS.

Run the tests with `flutter test`.

## API Response

The app reads `GET /api/product` and uses these fields: `data[].id`, `nama`, `harga`, `deskripsi`, and `image_path`.
