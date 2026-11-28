import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

const _collection = '/api/v1/education/';
const _id = '4cee71d3-f1d9-4abb-a46e-c5be93f9bf5f';
const _entry = Education(
  id: _id,
  institution: 'École de test',
  level: 'S2',
  major: 'Informatika',
  startYear: 2024,
  isOngoing: true,
);
const _fields = {
  'institution': 'École de test',
  'level': 'S2',
  'major': 'Informatika',
  'start_year': 2024,
  'graduation_year': null,
  'is_ongoing': true,
  'description': null,
};

ApiClient _api(MockClientHandler handler) =>
    ApiClient(baseUrl: 'https://example.com/', client: MockClient(handler));

http.Response _json(Object value, int status) =>
    http.Response.bytes(utf8.encode(jsonEncode(value)), status);

void main() {
  test('public GET sends no token and decodes the UTF-8 list', () async {
    final api = _api((request) async {
      expect(request.method, 'GET');
      expect(request.url.toString(), 'https://example.com$_collection');
      expect(request.headers['Accept'], 'application/json');
      expect(request.headers['Authorization'], isNull);
      return _json([
        {'id': _id, ..._fields},
      ], 200);
    });

    final entries = await api.getEducation();
    expect(entries.single.id, _id);
    expect(entries.single.institution, 'École de test');
    expect(entries.single.graduationYear, isNull);
  });

  test(
    'authenticated POST and PATCH serialize writes without the UUID',
    () async {
      final requests = <http.Request>[];
      final api = _api((request) async {
        requests.add(request);
        expect(request.headers['Authorization'], 'Token fixture-token');
        expect(
          request.headers['Content-Type'],
          'application/json; charset=UTF-8',
        );
        expect(jsonDecode(request.body), _fields);
        return _json({
          'id': _id,
          ..._fields,
        }, request.method == 'POST' ? 201 : 200);
      });

      expect(
        (await api.createEducation(_entry, token: 'fixture-token')).id,
        _id,
      );
      expect(
        (await api.updateEducation(_id, _entry, token: 'fixture-token')).id,
        _id,
      );
      expect(requests.map((r) => (r.method, r.url.path)), [
        ('POST', _collection),
        ('PATCH', '$_collection$_id/'),
      ]);
    },
  );

  test('authenticated DELETE accepts a 204 with no JSON body', () async {
    var called = false;
    final api = _api((request) async {
      called = true;
      expect(request.method, 'DELETE');
      expect(request.url.path, '$_collection$_id/');
      expect(request.headers['Authorization'], 'Token fixture-token');
      return http.Response('', 204);
    });

    await api.deleteEducation(_id, token: 'fixture-token');
    expect(called, isTrue);
  });

  test(
    'permission lookup is authenticated and returns typed role flags',
    () async {
      final api = _api((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '${_collection}permissions/');
        expect(request.headers['Authorization'], 'Token fixture-token');
        return _json({'can_edit': true, 'can_delete': false}, 200);
      });

      expect(await api.getEducationPermissions(token: 'fixture-token'), (
        canEdit: true,
        canDelete: false,
      ));
    },
  );

  test(
    'all write methods propagate a revoked-token 401 as ApiException',
    () async {
      final api = _api((_) async => _json({'detail': 'Invalid token.'}, 401));
      for (final operation in <Future<Object?> Function()>[
        () => api.createEducation(_entry, token: 'revoked-token'),
        () => api.updateEducation(_id, _entry, token: 'revoked-token'),
        () async {
          await api.deleteEducation(_id, token: 'revoked-token');
          return null;
        },
      ]) {
        await expectLater(
          operation(),
          throwsA(
            isA<ApiException>()
                .having((error) => error.statusCode, 'statusCode', 401)
                .having(
                  (error) => error.message,
                  'message',
                  contains('Invalid token.'),
                ),
          ),
        );
      }
    },
  );

  test(
    'non-2xx and malformed success responses have different errors',
    () async {
      final unavailable = _api(
        (_) async => http.Response('<html>Offline</html>', 503),
      );
      final malformed = _api((_) async => _json({'unexpected': []}, 200));
      final forbidden = _api((_) async => _json({'detail': 'Forbidden'}, 403));

      await expectLater(
        unavailable.getEducation(),
        throwsA(
          isA<ApiException>().having(
            (error) => error.statusCode,
            'statusCode',
            503,
          ),
        ),
      );
      await expectLater(malformed.getEducation(), throwsFormatException);
      final invalidFields = _api(
        (_) async => _json([
          {'id': _id},
        ], 200),
      );
      await expectLater(
        invalidFields.getEducation(),
        throwsA(isA<CheckedFromJsonException>()),
      );
      await expectLater(
        forbidden.deleteEducation(_id, token: 'fixture-token'),
        throwsA(
          isA<ApiException>().having(
            (error) => error.statusCode,
            'statusCode',
            403,
          ),
        ),
      );
    },
  );
}
