import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maeumteum/main.dart';
import 'package:maeumteum/viewmodels/mood_app_view_model.dart';

import 'support/fake_mood_repository.dart';

void main() {
  testWidgets('validates, creates, and shares a saved record', (tester) async {
    DateTime fixedNow() => DateTime(2026, 12, 14, 18);
    final repository = FakeMoodRepository(now: fixedNow);
    final viewModel = MoodAppViewModel(repository, now: fixedNow);

    await tester.pumpWidget(MaeumteumApp(viewModel: viewModel, now: fixedNow));
    await tester.pumpAndSettle();

    expect(find.text('오늘의 마음은 어떤가요?'), findsOneWidget);
    await tester.tap(find.text('기록 시작하기'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('서버에 저장하기'));
    await tester.tap(find.text('서버에 저장하기'));
    await tester.pumpAndSettle();
    expect(find.text('감정을 하나 선택해 주세요.'), findsOneWidget);
    expect(repository.createCalls, 0);

    await tester.tap(find.text('평온'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField), '오늘은 차분했다.');
    await tester.ensureVisible(find.text('서버에 저장하기'));
    await tester.tap(find.text('서버에 저장하기'));
    await tester.pumpAndSettle();

    expect(repository.createCalls, 1);
    expect(find.text('오늘의 마음 · 평온'), findsOneWidget);

    await tester.tap(find.text('기록'));
    await tester.pumpAndSettle();
    expect(find.text('나의 기록'), findsOneWidget);
    expect(find.text('평온'), findsWidgets);

    await tester.tap(find.text('평온').first);
    await tester.pumpAndSettle();
    expect(find.text('기록 상세'), findsOneWidget);
    expect(find.text('이 기록 수정하기'), findsOneWidget);
  });
}
