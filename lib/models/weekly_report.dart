import 'mood_entry.dart';
import '../utils/date_utils.dart';

class WeeklyReport {
  const WeeklyReport({
    required this.rangeStart,
    required this.rangeEnd,
    required this.recordedDays,
    required this.topMoodLabel,
    required this.topMoodEmoji,
    required this.topTags,
    required this.moodFlow,
    required this.summary,
    required this.includesSample,
  });

  final String rangeStart;
  final String rangeEnd;
  final int recordedDays;
  final String topMoodLabel;
  final String topMoodEmoji;
  final List<ReportTagCount> topTags;
  final List<ReportMoodDay> moodFlow;
  final String summary;
  final bool includesSample;

  factory WeeklyReport.fromJson(Map<String, dynamic> json) {
    return WeeklyReport(
      rangeStart: json['rangeStart'] as String,
      rangeEnd: json['rangeEnd'] as String,
      recordedDays: json['recordedDays'] as int,
      topMoodLabel: json['topMoodLabel'] as String,
      topMoodEmoji: json['topMoodEmoji'] as String,
      topTags: (json['topTags'] as List<dynamic>? ?? const [])
          .map(
            (item) =>
                ReportTagCount.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(growable: false),
      moodFlow: (json['moodFlow'] as List<dynamic>? ?? const [])
          .map(
            (item) =>
                ReportMoodDay.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(growable: false),
      summary: json['summary'] as String,
      includesSample: json['includesSample'] as bool? ?? false,
    );
  }

  factory WeeklyReport.fromRecords(List<MoodEntry> records, {DateTime? now}) {
    final end = dateOnly(now ?? DateTime.now());
    final start = end.subtract(const Duration(days: 6));
    final inRange = records.where((entry) {
      final date = DateTime.tryParse(entry.date);
      if (date == null) return false;
      return !date.isBefore(start) && !date.isAfter(end);
    }).toList()..sort((a, b) => a.date.compareTo(b.date));

    final moodCounts = <String, int>{};
    final moodEmoji = <String, String>{};
    final tagCounts = <String, int>{};
    for (final entry in inRange) {
      moodCounts.update(
        entry.moodLabel,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
      moodEmoji[entry.moodLabel] = entry.moodEmoji;
      for (final tag in entry.situations) {
        tagCounts.update(tag, (value) => value + 1, ifAbsent: () => 1);
      }
    }

    final topMood = moodCounts.entries.isEmpty
        ? null
        : moodCounts.entries.reduce((a, b) => a.value >= b.value ? a : b);
    final tags = tagCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    final flow = inRange.reversed
        .take(7)
        .map(
          (entry) => ReportMoodDay(
            weekday: weekdays[DateTime.parse(entry.date).weekday - 1],
            emoji: entry.moodEmoji,
          ),
        )
        .toList(growable: false);

    final summary = inRange.isEmpty
        ? '최근 7일 동안 저장된 기록이 없어요.'
        : inRange.length < 3
        ? '이번 주에는 ${inRange.length}일 기록했어요. 기록이 더 쌓이면 흐름을 천천히 돌아볼 수 있어요.'
        : '이번 주에는 ${inRange.length}일 기록했고, ${topMood!.key} 감정을 가장 자주 남겼어요.';

    return WeeklyReport(
      rangeStart: apiDate(start),
      rangeEnd: apiDate(end),
      recordedDays: inRange.length,
      topMoodLabel: topMood?.key ?? '기록 없음',
      topMoodEmoji: topMood == null ? '·' : moodEmoji[topMood.key] ?? '·',
      topTags: tags
          .take(3)
          .map((entry) => ReportTagCount(label: entry.key, count: entry.value))
          .toList(growable: false),
      moodFlow: flow,
      summary: summary,
      includesSample: inRange.any((entry) => entry.isSample),
    );
  }
}

class ReportTagCount {
  const ReportTagCount({required this.label, required this.count});

  final String label;
  final int count;

  factory ReportTagCount.fromJson(Map<String, dynamic> json) {
    return ReportTagCount(
      label: json['label'] as String,
      count: json['count'] as int,
    );
  }
}

class ReportMoodDay {
  const ReportMoodDay({required this.weekday, required this.emoji});

  final String weekday;
  final String emoji;

  factory ReportMoodDay.fromJson(Map<String, dynamic> json) {
    return ReportMoodDay(
      weekday: json['weekday'] as String,
      emoji: json['emoji'] as String,
    );
  }
}
