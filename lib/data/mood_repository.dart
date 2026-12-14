import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/app_data.dart';
import '../models/mood_entry.dart';

abstract class MoodRepository {
  Future<AppData> fetchBootstrap({String path = '/bootstrap'});

  Future<List<MoodEntry>> fetchRecords();

  Future<MoodEntry> createRecord(MoodEntry entry);

  Future<MoodEntry> updateRecord(MoodEntry entry);
}

class HttpMoodRepository implements MoodRepository {
  HttpMoodRepository({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000',
  );

  @override
  Future<AppData> fetchBootstrap({String path = '/bootstrap'}) async {
    final response = await _client
        .get(Uri.parse('$baseUrl$path'))
        .timeout(const Duration(seconds: 6));
    if (response.statusCode != 200) {
      throw Exception('GET $path 실패 (${response.statusCode})');
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw Exception('서버 응답 형식이 올바르지 않습니다.');
    }
    return AppData.fromJson(decoded);
  }

  @override
  Future<List<MoodEntry>> fetchRecords() async {
    final response = await _client
        .get(Uri.parse('$baseUrl/records'))
        .timeout(const Duration(seconds: 6));
    if (response.statusCode != 200) {
      throw Exception('GET /records 실패 (${response.statusCode})');
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List<dynamic>) {
      throw Exception('기록 응답 형식이 올바르지 않습니다.');
    }
    return decoded
        .map(
          (item) => MoodEntry.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList(growable: false);
  }

  @override
  Future<MoodEntry> createRecord(MoodEntry entry) async {
    final response = await _client
        .post(
          Uri.parse('$baseUrl/records'),
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode(entry.toCreateJson()),
        )
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 201) {
      throw Exception('POST /records 실패 (${response.statusCode})');
    }
    return MoodEntry.fromJson(
      Map<String, dynamic>.from(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map,
      ),
    );
  }

  @override
  Future<MoodEntry> updateRecord(MoodEntry entry) async {
    final response = await _client
        .patch(
          Uri.parse('$baseUrl/records/${entry.id}'),
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode(entry.toUpdateJson()),
        )
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      throw Exception('PATCH /records/${entry.id} 실패 (${response.statusCode})');
    }
    return MoodEntry.fromJson(
      Map<String, dynamic>.from(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map,
      ),
    );
  }
}
