import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/screens/education_detail_screen.dart';
import 'package:myportofolio_mobile/screens/education_form.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

const _collection = '/api/v1/education/';
const _id = 'd41b3d93-61f9-461b-a918-c2bc2b7fce58';
const _detail = '$_collection$_id/';
const _entry = {
  'id': _id,
  'institution': 'Kampus Fixture',
  'level': 'S1',
  'major': 'Informatika',
  'start_year': 2022,
  'graduation_year': 2025,
  'is_ongoing': false,
  'description': 'Deskripsi pendidikan',
};

http.Response _json(Object data, [int status = 200]) =>
    http.Response(jsonEncode(data), status);

Future<void> _launch(WidgetTester tester, MockClientHandler handler) async {
  await tester.pumpWidget(
    MyApp(
      apiClient: ApiClient(
        baseUrl: 'https://example.com',
        client: MockClient(handler),
      ),
    ),
  );
}

Future<void> _tap(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> _login(WidgetTester tester, {String username = 'owner'}) async {
  expect(find.byType(LoginScreen), findsOneWidget);
  await tester.enterText(find.byType(TextFormField).first, username);
  await tester.enterText(find.byType(TextFormField).last, 'fixture-password');
  await _tap(tester, find.widgetWithText(ElevatedButton, 'Login'));
}

Future<void> _enter(WidgetTester tester, String field, String value) async {
  final finder = find.byKey(ValueKey(field));
  await tester.ensureVisible(finder);
  await tester.enterText(finder, value);
}

Future<void> _fillForm(WidgetTester tester) async {
  await _enter(tester, 'institution-field', ' Kampus Baru ');
  await _tap(tester, find.byKey(const ValueKey('education-level-0')));
  await _tap(tester, find.text('S1').last);
  await _enter(tester, 'major-field', 'Ilmu Komputer');
  await _enter(tester, 'start-year-field', '2022');
  await _enter(tester, 'graduation-year-false', '2025');
}

AuthState _auth(WidgetTester tester) =>
    tester.element(find.byType(Scaffold).first).read<AuthState>();

void main() {
  testWidgets('guest sees loading and opens a public detail from the drawer', (
    tester,
  ) async {
    final response = Completer<http.Response>();
    var requests = 0;
    await _launch(tester, (request) {
      requests++;
      expect(request.url.path, _collection);
      expect(request.headers['Authorization'], isNull);
      return response.future;
    });
    await _tap(tester, find.byTooltip('Open navigation menu'));
    await tester.tap(find.text('Education'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    response.complete(_json([_entry]));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Kampus Fixture'));
    expect(find.byType(EducationDetailScreen), findsOneWidget);
    expect(find.text('Informatika'), findsOneWidget);
    expect(find.text('2022'), findsOneWidget);
    expect(find.text('Lulus tahun 2025'), findsOneWidget);
    expect(find.text('Deskripsi pendidikan'), findsOneWidget);
    expect(find.text(_id), findsOneWidget);
    expect(find.text('Edit Pendidikan'), findsNothing);
    expect(find.text('Hapus Pendidikan'), findsNothing);
    expect(requests, 1);
  });

  testWidgets('Retry and pull to refresh recover from list errors', (
    tester,
  ) async {
    var requests = 0;
    await _launch(tester, (request) async {
      expect(request.url.path, _collection);
      return switch (++requests) {
        1 => http.Response('<html>Server failure</html>', 503),
        2 => _json([]),
        _ => _json([_entry]),
      };
    });
    await _tap(tester, find.text('Lihat Pendidikan'));
    expect(find.text('Gagal memuat pendidikan (HTTP 503).'), findsOneWidget);
    expect(find.textContaining('<html>'), findsNothing);
    await _tap(tester, find.text('Retry'));
    expect(find.text('Belum ada riwayat pendidikan.'), findsOneWidget);

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, 350));
    await tester.pumpAndSettle();
    expect(find.text('Kampus Fixture'), findsOneWidget);
    expect(requests, 3);
  });

  testWidgets(
    'create requires login, prevents duplicate POST and reloads list',
    (tester) async {
      Map<String, Object?>? saved;
      final pending = Completer<http.Response>();
      var writes = 0;
      await _launch(tester, (request) async {
        if (request.url.path == '/api/v1/auth/token/') {
          return _json({'token': 'fixture-token'});
        }
        expect(request.url.path, _collection);
        if (request.method == 'GET') {
          expect(request.headers['Authorization'], isNull);
          return _json([?saved]);
        }
        expect(request.method, 'POST');
        expect(request.headers['Authorization'], 'Token fixture-token');
        final payload = jsonDecode(request.body) as Map<String, Object?>;
        expect(payload['institution'], 'Kampus Baru');
        expect(payload['id'], isNull);
        writes++;
        return pending.future;
      });

      await _tap(tester, find.text('Lihat Pendidikan'));
      await _tap(tester, find.byTooltip('Tambah Pendidikan'));
      expect(find.byType(LoginScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(EducationFormPage), findsNothing);

      await _tap(tester, find.byTooltip('Tambah Pendidikan'));
      await _login(tester);
      expect(_auth(tester).token, 'fixture-token');
      await _fillForm(tester);
      await _tap(tester, find.text('Simpan'));
      expect(writes, 1);
      final saving = find.widgetWithText(FilledButton, 'Menyimpan…');
      expect(tester.widget<FilledButton>(saving).onPressed, isNull);
      await _tap(tester, saving);
      expect(writes, 1);

      saved = {..._entry, 'institution': 'Kampus Baru'};
      pending.complete(_json(saved!, 201));
      await tester.pumpAndSettle();
      expect(find.text('Pendidikan berhasil ditambahkan.'), findsOneWidget);
      await _tap(tester, find.text('Tutup'));
      expect(find.text('Riwayat Pendidikan'), findsOneWidget);
      expect(find.text('Kampus Baru'), findsOneWidget);
    },
  );

  testWidgets('owner edits a prefilled entry and confirms deletion', (
    tester,
  ) async {
    Map<String, Object?>? saved = _entry;
    var patchCount = 0;
    var deleteCount = 0;
    await _launch(tester, (request) async {
      if (request.url.path == '/api/v1/auth/token/') {
        return _json({'token': 'fixture-token'});
      }
      if (request.url.path == _collection) return _json([?saved]);
      expect(request.headers['Authorization'], 'Token fixture-token');
      if (request.url.path == '${_collection}permissions/') {
        return _json({'can_edit': true, 'can_delete': true});
      }
      expect(request.url.path, _detail);
      switch (request.method) {
        case 'PATCH':
          patchCount++;
          final payload = jsonDecode(request.body) as Map<String, Object?>;
          expect(payload['major'], 'Ilmu Komputer');
          expect(payload['id'], isNull);
          saved = {'id': _id, ...payload};
          return _json(saved!);
        case 'DELETE':
          deleteCount++;
          saved = null;
          return http.Response('', 204);
        default:
          fail('Unexpected method: ${request.method}');
      }
    });

    await _tap(tester, find.text('Login'));
    await _login(tester);
    await _tap(tester, find.text('Lihat Pendidikan'));
    await _tap(tester, find.text('Kampus Fixture'));
    await _tap(tester, find.text('Edit Pendidikan'));
    expect(find.text('Kampus Fixture'), findsOneWidget);
    expect(find.text('Informatika'), findsOneWidget);
    expect(find.text('2025'), findsOneWidget);

    await _enter(tester, 'major-field', ' ');
    await _tap(tester, find.text('Simpan'));
    expect(
      find.text('Jurusan atau program studi wajib diisi.'),
      findsOneWidget,
    );
    expect(patchCount, 0);
    await _enter(tester, 'major-field', 'Ilmu Komputer');
    await _tap(tester, find.text('Simpan'));
    expect(find.text('Pendidikan berhasil diperbarui.'), findsOneWidget);
    await _tap(tester, find.text('Tutup'));
    expect(find.text('Ilmu Komputer'), findsOneWidget);
    expect(patchCount, 1);

    await _tap(tester, find.text('Hapus Pendidikan'));
    expect(find.text('Hapus pendidikan?'), findsOneWidget);
    await _tap(tester, find.text('Batal'));
    expect(deleteCount, 0);

    await _tap(tester, find.text('Hapus Pendidikan'));
    await _tap(tester, find.text('Hapus'));
    expect(deleteCount, 1);
    expect(find.text('Pendidikan berhasil dihapus.'), findsOneWidget);
    expect(find.text('Belum ada riwayat pendidikan.'), findsOneWidget);
  });

  testWidgets(
    'expired POST clears AuthState and preserves the form for retry',
    (tester) async {
      var loginCount = 0;
      var postCount = 0;
      await _launch(tester, (request) async {
        if (request.url.path == '/api/v1/auth/token/') {
          return _json({'token': 'fixture-token-${++loginCount}'});
        }
        expect(request.url.path, _collection);
        expect(request.method, 'POST');
        expect(
          request.headers['Authorization'],
          'Token fixture-token-${++postCount}',
        );
        final payload = jsonDecode(request.body) as Map<String, Object?>;
        expect(payload['institution'], 'Kampus Baru');
        return postCount == 1
            ? _json({'detail': 'Invalid token.'}, 401)
            : _json({'id': _id, ...payload}, 201);
      });

      await _tap(tester, find.text('Tambah Pendidikan'));
      await _login(tester);
      await _fillForm(tester);
      await _tap(tester, find.text('Simpan'));
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.textContaining('Sesi telah berakhir'), findsOneWidget);
      expect(_auth(tester).token, isNull);
      await _login(tester);
      expect(_auth(tester).token, 'fixture-token-2');
      expect(postCount, 1);
      await _tap(tester, find.text('Simpan'));
      expect(postCount, 2);
      expect(find.text('Pendidikan berhasil ditambahkan.'), findsOneWidget);
    },
  );

  testWidgets('Editor only sees edit and a 403 preserves the draft and token', (
    tester,
  ) async {
    await _launch(tester, (request) async {
      if (request.url.path == '/api/v1/auth/token/') {
        return _json({'token': 'editor-token'});
      }
      if (request.url.path == _collection) return _json([_entry]);
      expect(request.headers['Authorization'], 'Token editor-token');
      if (request.url.path == '${_collection}permissions/') {
        return _json({'can_edit': true, 'can_delete': false});
      }
      expect(request.url.path, _detail);
      expect(request.method, 'PATCH');
      return _json({'detail': 'Permission changed.'}, 403);
    });

    await _tap(tester, find.text('Login'));
    await _login(tester, username: 'editor');
    await _tap(tester, find.text('Lihat Pendidikan'));
    await _tap(tester, find.text('Kampus Fixture'));
    expect(find.text('Hapus Pendidikan'), findsNothing);
    await _tap(tester, find.text('Edit Pendidikan'));
    await _enter(tester, 'major-field', 'Draft perubahan');
    await _tap(tester, find.text('Simpan'));
    expect(find.textContaining('HTTP 403'), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
    expect(find.text('Draft perubahan'), findsOneWidget);
    expect(_auth(tester).token, 'editor-token');
  });

  testWidgets('detail permission lookup can be retried after a server error', (
    tester,
  ) async {
    var permissionRequests = 0;
    await _launch(tester, (request) async {
      if (request.url.path == '/api/v1/auth/token/') {
        return _json({'token': 'fixture-token'});
      }
      if (request.url.path == _collection) return _json([_entry]);
      expect(request.url.path, '${_collection}permissions/');
      expect(request.headers['Authorization'], 'Token fixture-token');
      return ++permissionRequests == 1
          ? http.Response('', 503)
          : _json({'can_edit': false, 'can_delete': false});
    });

    await _tap(tester, find.text('Login'));
    await _login(tester);
    await _tap(tester, find.text('Lihat Pendidikan'));
    await _tap(tester, find.text('Kampus Fixture'));
    expect(find.text('Deskripsi pendidikan'), findsOneWidget);
    await _tap(tester, find.text('Gagal memeriksa izin. Coba lagi'));
    expect(permissionRequests, 2);
    expect(find.text('Edit Pendidikan'), findsNothing);
    expect(find.text('Hapus Pendidikan'), findsNothing);
    expect(find.text('Gagal memeriksa izin. Coba lagi'), findsNothing);
  });

  testWidgets('revoked DELETE requests login without removing the entry', (
    tester,
  ) async {
    var deletes = 0;
    await _launch(tester, (request) async {
      if (request.url.path == '/api/v1/auth/token/') {
        return _json({'token': 'fixture-token'});
      }
      if (request.url.path == _collection) return _json([_entry]);
      if (request.url.path == '${_collection}permissions/') {
        return _json({'can_edit': true, 'can_delete': true});
      }
      expect(request.url.path, _detail);
      expect(request.method, 'DELETE');
      expect(request.headers['Authorization'], 'Token fixture-token');
      deletes++;
      return _json({'detail': 'Invalid token.'}, 401);
    });

    await _tap(tester, find.text('Login'));
    await _login(tester);
    await _tap(tester, find.text('Lihat Pendidikan'));
    await _tap(tester, find.text('Kampus Fixture'));
    await _tap(tester, find.text('Hapus Pendidikan'));
    await _tap(tester, find.text('Hapus'));
    expect(_auth(tester).isLoggedIn, isFalse);
    expect(find.byType(LoginScreen), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(deletes, 1);
    expect(find.text('Kampus Fixture'), findsOneWidget);
    expect(find.text('Hapus Pendidikan'), findsNothing);
  });
}
