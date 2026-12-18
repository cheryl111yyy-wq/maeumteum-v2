import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maeumteum/main.dart';
import 'package:maeumteum/models/app_data.dart';
import 'package:maeumteum/theme/app_theme.dart';
import 'package:maeumteum/viewmodels/mood_app_view_model.dart';
import 'package:maeumteum/widgets/common_widgets.dart';

import 'support/fake_mood_repository.dart';

void main() {
  DateTime fixedNow() => DateTime(2026, 12, 14, 18);

  Future<void> setPhoneSize(WidgetTester tester) async {
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(780, 1688);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
  }

  Future<void> pumpApp(WidgetTester tester) async {
    await setPhoneSize(tester);
    final repository = FakeMoodRepository(now: fixedNow);
    await tester.pumpWidget(
      MaeumteumApp(
        viewModel: MoodAppViewModel(repository, now: fixedNow),
        now: fixedNow,
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> pumpState(
    WidgetTester tester,
    AppLoadState state,
    String errorMessage, {
    bool settle = true,
  }) async {
    await setPhoneSize(tester);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: Scaffold(
          body: AppStateView(
            state: state,
            errorMessage: errorMessage,
            onRetry: () async {},
          ),
        ),
      ),
    );
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('render five product screens', (tester) async {
    await pumpApp(tester);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/today.png'),
    );

    await tester.tap(find.text('기록 시작하기'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/record.png'),
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('기록'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/history.png'),
    );

    await tester.tap(find.text('평온').first);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/detail.png'),
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('리포트'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/report.png'),
    );
  });

  testWidgets('render request and adaptive state screens', (tester) async {
    await pumpState(tester, AppLoadState.loading, '', settle: false);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/loading.png'),
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await pumpState(tester, AppLoadState.empty, '');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/empty.png'),
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await pumpState(
      tester,
      AppLoadState.error,
      'Exception: GET /unreachable 실패 (404)',
    );
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/error.png'),
    );

    await tester.pumpWidget(const SizedBox.shrink());
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(2000, 1480);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaeumteumApp(
        viewModel: MoodAppViewModel(
          FakeMoodRepository(now: fixedNow),
          now: fixedNow,
        ),
        now: fixedNow,
      ),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/wide.png'),
    );
  });

  testWidgets('render dark pattern lab', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('디자인 실험실'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/lab.png'),
    );
  });
}
