import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/config.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/models/project.dart';

class ApiException implements Exception {
  const ApiException(this.statusCode, this.message);

  final int statusCode;
  final String message;

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class ApiClient {
  ApiClient({http.Client? client, this.baseUrl = apiBaseUrl})
    : _client = client ?? http.Client();

  static const _timeout = Duration(seconds: 15);
  static const _educationPath = '/api/v1/education/';
  static const _projectPath = '/api/v1/projects/';
  static const _acceptJson = {'Accept': 'application/json'};
  static const _jsonHeaders = {
    ..._acceptJson,
    'Content-Type': 'application/json; charset=UTF-8',
  };

  final http.Client _client;
  final String baseUrl;

  Uri _uri(String path) => Uri.parse(baseUrl).resolve(path);

  Future<List<Project>> getProjects() async {
    final response = await _client
        .get(_uri(_projectPath), headers: _acceptJson)
        .timeout(_timeout);
    _ensureSuccess(response);
    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    return decoded
        .map((item) => Project.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Project> createProject(
    Project project, {
    required String token,
  }) async {
    final response = await _client
        .post(
          _uri(_projectPath),
          headers: {..._jsonHeaders, 'Authorization': 'Token $token'},
          body: jsonEncode(project.toJson()),
        )
        .timeout(_timeout);
    _ensureSuccess(response);
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    return Project.fromJson(decoded as Map<String, dynamic>);
  }

  Future<List<Education>> getEducation() async {
    final response = await _client
        .get(_uri(_educationPath), headers: _acceptJson)
        .timeout(_timeout);
    switch (_decodeResponse(response)) {
      case final List<Object?> entries:
        return entries
            .map((entry) => Education.fromJson(_jsonObject(entry)))
            .toList();
      default:
        throw const FormatException('Expected an Education list.');
    }
  }

  Future<Education> createEducation(
    Education entry, {
    required String token,
  }) async {
    final response = await _client
        .post(
          _uri(_educationPath),
          headers: _educationWriteHeaders(token),
          body: jsonEncode(entry.toJson()),
        )
        .timeout(_timeout);
    return Education.fromJson(_jsonObject(_decodeResponse(response)));
  }

  Future<Education> updateEducation(
    String id,
    Education entry, {
    required String token,
  }) async {
    final response = await _client
        .patch(
          _educationUri(id),
          headers: _educationWriteHeaders(token),
          body: jsonEncode(entry.toJson()),
        )
        .timeout(_timeout);
    return Education.fromJson(_jsonObject(_decodeResponse(response)));
  }

  Future<void> deleteEducation(String id, {required String token}) async {
    final response = await _client
        .delete(
          _educationUri(id),
          headers: {..._acceptJson, 'Authorization': 'Token $token'},
        )
        .timeout(_timeout);
    _ensureSuccess(response);
  }

  Future<({bool canEdit, bool canDelete})> getEducationPermissions({
    required String token,
  }) async {
    final response = await _client
        .get(
          _uri('${_educationPath}permissions/'),
          headers: {..._acceptJson, 'Authorization': 'Token $token'},
        )
        .timeout(_timeout);
    switch (_decodeResponse(response)) {
      case {'can_edit': final bool canEdit, 'can_delete': final bool canDelete}:
        return (canEdit: canEdit, canDelete: canDelete);
      default:
        throw const FormatException('Expected Education permissions.');
    }
  }

  Uri _educationUri(String id) =>
      _uri('$_educationPath${Uri.encodeComponent(id)}/');

  Map<String, String> _educationWriteHeaders(String token) => {
    ..._jsonHeaders,
    'Authorization': 'Token $token',
  };

  Object? _decodeResponse(http.Response response) {
    _ensureSuccess(response);
    return jsonDecode(utf8.decode(response.bodyBytes));
  }

  Map<String, Object?> _jsonObject(Object? decoded) {
    if (decoded is Map<String, Object?>) return decoded;
    throw const FormatException('Expected a JSON object.');
  }

  Future<String> obtainToken(String username, String password) async {
    final response = await _client
        .post(
          _uri('/api/v1/auth/token/'),
          headers: _jsonHeaders,
          body: jsonEncode({'username': username, 'password': password}),
        )
        .timeout(_timeout);
    _ensureSuccess(response);
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded case {'token': final String token} when token.isNotEmpty) {
      return token;
    }
    throw const FormatException('Missing authentication token.');
  }

  Future<void> logout({required String token}) async {
    final response = await _client
        .post(
          _uri('/api/v1/auth/logout/'),
          headers: {..._acceptJson, 'Authorization': 'Token $token'},
        )
        .timeout(_timeout);
    _ensureSuccess(response);
  }

  void _ensureSuccess(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(response.statusCode, response.body);
    }
  }
}
