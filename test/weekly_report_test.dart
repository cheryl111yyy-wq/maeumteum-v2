import 'package:flutter_test/flutter_test.dart';
import 'package:maeumteum/models/mood_entry.dart';
import 'package:maeumteum/models/weekly_report.dart';

void main() {
  test('computes the weekly report from saved records', () {
    final now = DateTime(2026, 12, 14);
    final records = [
      MoodEntry(
        id: '1',
        date: '2026-12-12',
        moodId: 2,
        moodLabel: '평온',
        moodEmoji: '😌',
        situations: const ['휴식'],
        note: '',
        isSample: false,
      ),
      MoodEntry(
        id: '2',
        date: '2026-12-13',
        moodId: 2,
        moodLabel: '평온',
        moodEmoji: '😌',
        situations: const ['과제', '수업'],
        note: '',
        isSample: false,
      ),
    ];

    final report = WeeklyReport.fromRecords(records, now: now);

    expect(report.rangeStart, '2026-12-08');
    expect(report.rangeEnd, '2026-12-14');
    expect(report.recordedDays, 2);
    expect(report.topMoodLabel, '평온');
    expect(report.topTags, hasLength(3));
    expect(
      report.topTags.map((item) => item.label),
      containsAll(<String>['휴식', '과제', '수업']),
    );
    expect(report.moodFlow, hasLength(2));
  });
}
