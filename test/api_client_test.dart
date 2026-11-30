import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

const _jsonHeaders = {'content-type': 'application/json'};

const _experienceBody = '''
{
  "id": "6f0f3b8e-3f0a-4a53-9a43-3b3a1f0c0002",
  "title": "Backend Intern",
  "description": "Membuat endpoint DRF.",
  "category": "internship",
  "category_label": "Internship",
  "thumbnail": null,
  "started_at": "2026-02-01T08:00:00Z",
  "ended_at": null,
  "is_ongoing": true,
  "star_count": 0
}
''';

void main() {
  group('getExperiences', () {
    test('memparse daftar dan tidak mengirim token', () async {
      late http.Request captured;
      final api = ApiClient(
        client: MockClient((request) async {
          captured = request;
          return http.Response(
            '[$_experienceBody]',
            200,
            headers: _jsonHeaders,
          );
        }),
        baseUrl: 'http://test',
      );

      final result = await api.getExperiences();

      expect(captured.method, 'GET');
      expect(captured.url.toString(), 'http://test/api/v1/experiences/');
      expect(captured.headers.containsKey('Authorization'), isFalse);
      expect(result, hasLength(1));
      expect(result.first.title, 'Backend Intern');
      expect(result.first.thumbnail, isEmpty);
      expect(result.first.isOngoing, isTrue);
    });

    test('melempar ApiException pada respons non-2xx', () async {
      final api = ApiClient(
        client: MockClient((request) async => http.Response('boom', 500)),
        baseUrl: 'http://test',
      );

      await expectLater(
        api.getExperiences(),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 500),
        ),
      );
    });
  });

  group('createExperience', () {
    test('mengirim token dan hanya field yang boleh ditulis', () async {
      late http.Request captured;
      final api = ApiClient(
        client: MockClient((request) async {
          captured = request;
          return http.Response(_experienceBody, 201, headers: _jsonHeaders);
        }),
        baseUrl: 'http://test',
      );

      final created = await api.createExperience(
        const Experience(
          title: 'Backend Intern',
          description: 'Membuat endpoint DRF.',
          category: 'internship',
        ),
        token: 'abc123',
      );

      expect(captured.method, 'POST');
      expect(captured.url.toString(), 'http://test/api/v1/experiences/');
      expect(captured.headers['Authorization'], 'Token abc123');
      expect(jsonDecode(captured.body), {
        'title': 'Backend Intern',
        'description': 'Membuat endpoint DRF.',
        'category': 'internship',
        'thumbnail': '',
      });
      expect(created.id, '6f0f3b8e-3f0a-4a53-9a43-3b3a1f0c0002');
    });

    test('401 dilempar sebagai ApiException', () async {
      final api = ApiClient(
        client: MockClient(
          (request) async => http.Response(
            '{"detail":"Invalid token."}',
            401,
            headers: _jsonHeaders,
          ),
        ),
        baseUrl: 'http://test',
      );

      await expectLater(
        api.createExperience(
          const Experience(title: 'x', description: 'y'),
          token: 'expired',
        ),
        throwsA(
          isA<ApiException>()
              .having((e) => e.statusCode, 'statusCode', 401)
              .having(
                (e) => e.displayMessage,
                'displayMessage',
                'Invalid token.',
              ),
        ),
      );
    });
  });

  group('ApiException.displayMessage', () {
    test('menggabungkan error per field dari DRF', () {
      const error = ApiException(400, '{"title":["Title cannot be empty."]}');
      expect(error.displayMessage, 'title: Title cannot be empty.');
    });

    test('body non-JSON memakai pesan generik', () {
      const error = ApiException(502, '<html>Bad Gateway</html>');
      expect(error.displayMessage, 'Request failed (502)');
    });
  });
}
