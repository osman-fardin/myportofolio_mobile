import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

import 'support/experience_fixture.dart';

void main() {
  test(
    'Experience reads serializer fields and excludes all read-only metadata',
    () {
      final item = Experience.fromJson(experienceJson);
      expect(item.descriptionPoints, ['Memandu praktikum.', 'Menilai tugas.']);
      expect(item.categoryLabel, 'Part-Time');
      expect(item.starCount, 2);
      expect(item.isOngoing, isTrue);
      expect(item.toJson().keys.toSet(), {
        'title',
        'description',
        'category',
        'thumbnail',
        'started_at',
        'ended_at',
      });
      expect(item.toJson()['started_at'], '2026-11-01T02:30:00.000Z');
      expect(item.toJson()['ended_at'], isNull);
      expect(item.toJson()['thumbnail'], isNull);
    },
  );

  test(
    'Optional null fields and missing metadata have compatible defaults',
    () {
      final item = Experience.fromJson({
        'title': 'Research',
        'description': 'Analisis data.',
        'category': 'research',
        'started_at': '2026-01-01T00:00:00Z',
      });
      expect(item.id, isNull);
      expect(item.thumbnail, isNull);
      expect(item.endedAt, isNull);
      expect(item.descriptionPoints, isEmpty);
      expect(item.starCount, 0);
      expect(item.isStarred, isFalse);
    },
  );

  test(
    'Date offsets preserve instants and completed end serializes to UTC',
    () {
      final item = Experience.fromJson({
        ...experienceJson,
        'ended_at': '2026-11-01T11:00:00+08:00',
        'is_ongoing': false,
      });
      expect(
        item.endedAt!.difference(item.startedAt),
        const Duration(minutes: 30),
      );
      expect(item.toJson()['ended_at'], '2026-11-01T03:00:00.000Z');
      expect(item.isOngoing, isFalse);
    },
  );

  test('Public Experience GET has no token and decodes UTF-8 text', () async {
    final api = ApiClient(
      baseUrl: 'https://portfolio.test/',
      client: MockClient((r) async {
        expect(r.method, 'GET');
        expect(r.url.toString(), 'https://portfolio.test/api/v1/experiences/');
        expect(r.headers['Authorization'], isNull);
        return http.Response.bytes(
          utf8.encode(
            jsonEncode([
              {...experienceJson, 'title': 'Riset 日本'},
            ]),
          ),
          200,
        );
      }),
    );
    addTearDown(api.close);
    expect((await api.getExperiences()).single.title, 'Riset 日本');
  });

  test(
    'Experience POST sends token and form fields, returns server version',
    () async {
      final api = ApiClient(
        client: MockClient((r) async {
          expect(r.url.path, '/api/v1/experiences/');
          expect(r.method, 'POST');
          expect(r.headers['Authorization'], 'Token test-only-token');
          expect(r.headers['Content-Type'], contains('application/json'));
          final body = jsonDecode(r.body) as Map<String, dynamic>;
          expect(body.containsKey('id'), isFalse);
          expect(body.containsKey('star_count'), isFalse);
          expect(body['category'], 'part-time');
          return http.Response(
            jsonEncode({...experienceJson, 'title': 'Judul dari server'}),
            201,
          );
        }),
      );
      addTearDown(api.close);
      expect(
        (await api.createExperience(
          Experience.fromJson(experienceJson),
          token: 'test-only-token',
        )).title,
        'Judul dari server',
      );
    },
  );

  for (final status in [400, 401, 403, 500]) {
    test(
      'Experience HTTP $status becomes ApiException without raw HTML',
      () async {
        final api = ApiClient(
          client: MockClient(
            (_) async => http.Response('<html>private trace</html>', status),
          ),
        );
        addTearDown(api.close);
        await expectLater(
          api.createExperience(
            Experience.fromJson(experienceJson),
            token: 'fixture',
          ),
          throwsA(
            isA<ApiException>()
                .having((e) => e.statusCode, 'status', status)
                .having(
                  (e) => e.message,
                  'message',
                  isNot(contains('private trace')),
                ),
          ),
        );
      },
    );
  }

  test('A 200 response cannot masquerade as a confirmed creation', () async {
    final api = ApiClient(
      client: MockClient(
        (_) async => http.Response(jsonEncode(experienceJson), 200),
      ),
    );
    addTearDown(api.close);
    await expectLater(
      api.createExperience(
        Experience.fromJson(experienceJson),
        token: 'fixture',
      ),
      throwsA(
        isA<ApiException>().having(
          (e) => e.message,
          'message',
          contains('belum mengonfirmasi'),
        ),
      ),
    );
  });

  for (final payload in [
    'not JSON',
    '{}',
    '[null]',
    '[{"title":"Missing fields"}]',
    jsonEncode([
      {...experienceJson, 'started_at': 'invalid date'},
    ]),
  ]) {
    test('Malformed Experience response is reported: $payload', () async {
      final api = ApiClient(
        client: MockClient((_) async => http.Response(payload, 200)),
      );
      addTearDown(api.close);
      await expectLater(api.getExperiences(), throwsA(isA<ApiException>()));
    });
  }

  test('Network failure becomes a readable Experience error', () async {
    final api = ApiClient(
      client: MockClient(
        (_) async => throw http.ClientException('network details'),
      ),
    );
    addTearDown(api.close);
    await expectLater(
      api.getExperiences(),
      throwsA(
        isA<ApiException>()
            .having((e) => e.statusCode, 'status', 0)
            .having(
              (e) => e.message,
              'message',
              contains('Tidak dapat terhubung'),
            ),
      ),
    );
  });
}
