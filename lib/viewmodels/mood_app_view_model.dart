import 'package:flutter/foundation.dart';

import '../data/mood_repository.dart';
import '../models/app_data.dart';
import '../models/mood_entry.dart';
import '../models/weekly_report.dart';
import '../utils/date_utils.dart';

class MoodAppViewModel extends ChangeNotifier {
  MoodAppViewModel(this._repository, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final MoodRepository _repository;
  final DateTime Function() _now;

  AppData? data;
  List<MoodEntry> records = const [];
  AppLoadState loadState = AppLoadState.loading;
  String errorMessage = '';
  String dataModeLabel = '서버 데이터';
  DemoStatus demoStatus = DemoStatus.normal;
  bool saving = false;

  MoodEntry? get todayEntry {
    final today = apiDate(_now());
    for (final entry in records) {
      if (entry.date == today) return entry;
    }
    return null;
  }

  WeeklyReport? get weeklyReport {
    if (records.isEmpty) return null;
    return WeeklyReport.fromRecords(records, now: _now());
  }

  MoodEntry? recordById(String id) {
    for (final entry in records) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  Future<void> load() async {
    demoStatus = DemoStatus.normal;
    dataModeLabel = '서버 데이터';
    await _loadInternal('/bootstrap');
  }

  Future<void> loadDemo(DemoStatus status) async {
    demoStatus = status;
    switch (status) {
      case DemoStatus.normal:
        dataModeLabel = '서버 데이터';
        await _loadInternal('/bootstrap');
        return;
      case DemoStatus.loading:
        dataModeLabel = '로딩 상태 시연';
        await _loadInternal('/bootstrap', delay: true);
        return;
      case DemoStatus.empty:
        dataModeLabel = '빈 상태 시연';
        await _loadInternal('/emptyState');
        return;
      case DemoStatus.error:
        dataModeLabel = '오류 상태 시연';
        await _loadInternal('/unreachable');
        return;
    }
  }

  Future<void> _loadInternal(String path, {bool delay = false}) async {
    loadState = AppLoadState.loading;
    errorMessage = '';
    notifyListeners();
    try {
      if (delay) {
        await Future<void>.delayed(const Duration(milliseconds: 1400));
      }
      final bootstrap = await _repository.fetchBootstrap(path: path);
      data = bootstrap;
      records = bootstrap.isEmpty ? const [] : await _repository.fetchRecords();
      loadState = bootstrap.isEmpty ? AppLoadState.empty : AppLoadState.success;
    } catch (error) {
      data = null;
      records = const [];
      errorMessage = error.toString();
      loadState = AppLoadState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<MoodEntry> saveRecord(MoodEntry entry) async {
    saving = true;
    notifyListeners();
    try {
      final saved = entry.id.startsWith('local-')
          ? await _repository.createRecord(entry)
          : await _repository.updateRecord(entry);
      final updated = [...records]
        ..removeWhere((item) => item.id == saved.id || item.date == saved.date)
        ..add(saved);
      records = updated;
      return saved;
    } finally {
      saving = false;
      notifyListeners();
    }
  }
}
