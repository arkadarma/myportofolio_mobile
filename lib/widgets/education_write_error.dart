import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

Future<void> handleEducationWriteError(
  BuildContext context,
  Object error, {
  required String action,
  required String token,
}) async {
  final sessionExpired = error is ApiException && error.statusCode == 401;
  final auth = context.read<AuthState>();
  if (sessionExpired && !auth.clearSession(token: token)) return;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(_message(error, action))));

  if (sessionExpired) {
    await ensureLoggedIn(context);
  }
}

String _message(Object error, String action) {
  if (error is ApiException) {
    return switch (error.statusCode) {
      400 => 'Gagal $action (HTTP 400). ${_validationMessage(error.message)}',
      401 => 'Sesi telah berakhir. Silakan login kembali dan coba lagi.',
      403 => 'Anda tidak memiliki izin untuk $action (HTTP 403).',
      404 => 'Entri pendidikan tidak ditemukan (HTTP 404).',
      _ => 'Gagal $action (HTTP ${error.statusCode}). Coba lagi.',
    };
  }
  if (error is TimeoutException || error is http.ClientException) {
    return 'Koneksi ke server terputus. Periksa koneksi sebelum mencoba lagi.';
  }
  return 'Gagal $action. Respons server tidak dapat dibaca.';
}

String _validationMessage(String body) {
  try {
    if (jsonDecode(body) case final Map<String, Object?> fields) {
      for (final value in fields.values) {
        if (value case [final String first, ...]) return first;
      }
    }
  } on FormatException {
    // Proxy responses may not contain JSON.
  }
  return 'Periksa kembali data pendidikan.';
}
