import 'package:maeumteum/data/mood_repository.dart';
import 'package:maeumteum/models/app_data.dart';
import 'package:maeumteum/models/mood_entry.dart';
import 'package:maeumteum/models/mood_option.dart';
import 'package:maeumteum/utils/date_utils.dart';

class FakeMoodRepository implements MoodRepository {
  FakeMoodRepository({
    AppData? bootstrap,
    List<MoodEntry>? records,
    DateTime Function()? now,
  }) : bootstrap = bootstrap ?? buildTestData(),
       records = records ?? buildTestRecords((now ?? DateTime.now)());

  final AppData bootstrap;
  final List<MoodEntry> records;
  int createCalls = 0;
  int updateCalls = 0;

  @override
  Future<AppData> fetchBootstrap({String path = '/bootstrap'}) async {
    if (path == '/unreachable') throw Exception('테스트 오류');
    if (path == '/emptyState') {
      return const AppData(
        moods: [],
        situations: [],
        prompts: [],
        sampleRecords: [],
      );
    }
    return bootstrap;
  }

  @override
  Future<List<MoodEntry>> fetchRecords() async => [...records];

  @override
  Future<MoodEntry> createRecord(MoodEntry entry) async {
    createCalls++;
    final saved = entry.copyWith(id: 'created-$createCalls', isSample: false);
    records.add(saved);
    return saved;
  }

  @override
  Future<MoodEntry> updateRecord(MoodEntry entry) async {
    updateCalls++;
    final index = records.indexWhere((item) => item.id == entry.id);
    if (index >= 0) records[index] = entry;
    return entry;
  }
}

AppData buildTestData() {
  return const AppData(
    moods: [
      MoodOption(id: 1, label: '기쁨', emoji: '😊', colorHex: '#E8B4B8'),
      MoodOption(id: 2, label: '평온', emoji: '😌', colorHex: '#A8B8A0'),
      MoodOption(id: 5, label: '불안·긴장', emoji: '😣', colorHex: '#E7B99D'),
    ],
    situations: [
      SituationOption(id: 1, label: '수업', icon: 'class'),
      SituationOption(id: 2, label: '과제', icon: 'assignment'),
      SituationOption(id: 6, label: '휴식', icon: 'rest'),
    ],
    prompts: [
      PromptCard(
        id: 1,
        title: '오늘의 마음은 어떤가요?',
        subtitle: '부담 없이 지금의 감정을 골라 보세요.',
      ),
    ],
    sampleRecords: [],
  );
}

List<MoodEntry> buildTestRecords([DateTime? now]) {
  final today = now ?? DateTime.now();
  return [
    MoodEntry(
      id: 'sample-1',
      date: apiDate(today.subtract(const Duration(days: 2))),
      moodId: 2,
      moodLabel: '평온',
      moodEmoji: '😌',
      situations: const ['수업'],
      note: '차분하게 하루를 보냈다.',
      isSample: true,
    ),
    MoodEntry(
      id: 'sample-2',
      date: apiDate(today.subtract(const Duration(days: 1))),
      moodId: 5,
      moodLabel: '불안·긴장',
      moodEmoji: '😣',
      situations: const ['과제'],
      note: '과제 마감이 걱정됐다.',
      isSample: true,
    ),
  ];
}
