import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

const _experiencesJson = '''
[
  {
    "id": "6f0f3b8e-3f0a-4a53-9a43-3b3a1f0c0001",
    "title": "Mobile Developer Intern",
    "description": "Membangun fitur aplikasi Flutter.",
    "category": "internship",
    "category_label": "Internship",
    "thumbnail": null,
    "started_at": "2026-01-10T08:00:00Z",
    "ended_at": null,
    "is_ongoing": true,
    "star_count": 2,
    "is_starred": false,
    "can_edit": false,
    "can_delete": false
  }
]
''';

ApiClient _apiReturning(int status, String body) {
  return ApiClient(
    client: MockClient((request) async => http.Response(body, status)),
    baseUrl: 'http://test',
  );
}

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text));
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Tambah Pengalaman saat belum login membuka halaman Login', (
    tester,
  ) async {
    await tester.pumpWidget(MyApp(apiClient: ApiClient()));

    await _tapText(tester, 'Tambah Pengalaman');

    expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget);
    expect(find.text('Form Pengalaman'), findsNothing);
  });

  testWidgets('Tambah Pengalaman saat sudah login membuka form', (
    tester,
  ) async {
    await tester.pumpWidget(
      MyApp(apiClient: ApiClient(), initialToken: 'token-abc'),
    );

    await _tapText(tester, 'Tambah Pengalaman');

    expect(find.text('Form Pengalaman'), findsOneWidget);
  });

  testWidgets('Simpan dengan input kosong menampilkan error', (tester) async {
    await tester.pumpWidget(
      MyApp(apiClient: ApiClient(), initialToken: 'token-abc'),
    );
    await _tapText(tester, 'Tambah Pengalaman');

    await _tapText(tester, 'Simpan');

    expect(find.text('Judul tidak boleh kosong'), findsOneWidget);
    expect(find.text('Pengalaman Tersimpan!'), findsNothing);
  });

  testWidgets('Drawer punya opsi Experiences dan Add Experience', (
    tester,
  ) async {
    await tester.pumpWidget(MyApp(apiClient: ApiClient()));

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('Experiences'), findsOneWidget);
    expect(find.text('Add Experience'), findsOneWidget);
  });

  testWidgets('Daftar pengalaman tampil tanpa login', (tester) async {
    await tester.pumpWidget(
      MyApp(apiClient: _apiReturning(200, _experiencesJson)),
    );

    await _tapText(tester, 'Lihat Pengalaman');

    expect(find.text('Mobile Developer Intern'), findsOneWidget);
  });

  testWidgets('Daftar kosong menampilkan pesan empty state', (tester) async {
    await tester.pumpWidget(MyApp(apiClient: _apiReturning(200, '[]')));

    await _tapText(tester, 'Lihat Pengalaman');

    expect(find.text('No experiences found.'), findsOneWidget);
  });

  testWidgets('Error server menampilkan tombol Retry', (tester) async {
    await tester.pumpWidget(MyApp(apiClient: _apiReturning(500, 'oops')));

    await _tapText(tester, 'Lihat Pengalaman');

    expect(find.text('Retry'), findsOneWidget);
  });
}
