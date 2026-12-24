import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tugastigabelas/main.dart';
import 'package:tugastigabelas/product.dart';
import 'package:tugastigabelas/product_api.dart';

// Same shape as the response of laravel-product-api.
const _body = {
  'success': true,
  'data': [
    {
      'id': 1,
      'nama': 'Kopi Arabika',
      'harga': '75000.00',
      'deskripsi': 'Biji kopi 250 g',
      'image_path': null,
    },
    {
      'id': 2,
      'nama': 'Teh Hijau',
      'harga': 12500.5,
      'deskripsi': null,
      'image_path': null,
    },
  ],
};

ProductApi _api(int status) => ProductApi(
      baseUrl: 'http://test',
      client: MockClient(
        (request) async => http.Response(jsonEncode(_body), status),
      ),
    );

void main() {
  test('formats rupiah', () {
    expect(formatRupiah(500), 'Rp500');
    expect(formatRupiah(75000), 'Rp75.000');
    expect(formatRupiah(12500.5), 'Rp12.500,50');
  });

  testWidgets('shows, searches, and opens products', (tester) async {
    await tester.pumpWidget(ProductApp(api: _api(200)));
    await tester.pumpAndSettle();

    expect(find.text('Kopi Arabika'), findsOneWidget);
    expect(find.text('Rp75.000'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'teh');
    await tester.pump();
    expect(find.text('Kopi Arabika'), findsNothing);

    await tester.tap(find.text('Teh Hijau'));
    await tester.pumpAndSettle();
    expect(find.text('Tidak ada deskripsi.'), findsOneWidget);
  });

  testWidgets('offers a retry when the server fails', (tester) async {
    await tester.pumpWidget(ProductApp(api: _api(500)));
    await tester.pumpAndSettle();

    expect(find.text('Server mengembalikan kode 500.'), findsOneWidget);
    expect(find.text('Coba lagi'), findsOneWidget);
  });
}
