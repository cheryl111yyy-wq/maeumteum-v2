import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_theme.dart';
import '../viewmodels/mood_app_view_model.dart';
import '../widgets/common_widgets.dart';
import 'record_screen.dart';

class RecordDetailScreen extends StatelessWidget {
  const RecordDetailScreen({super.key, required this.recordId});

  final String recordId;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MoodAppViewModel>();
    final entry = viewModel.recordById(recordId);

    if (entry == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('기록 상세')),
        body: const ResponsivePage(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(22),
            child: EmptySection(
              title: '기록을 찾을 수 없어요',
              description: '기록 목록으로 돌아가 다시 선택해 주세요.',
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('기록 상세')),
      body: ResponsivePage(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            entry.moodEmoji,
                            style: const TextStyle(fontSize: 48),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entry.moodLabel,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  entry.date,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: AppColors.muted),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (entry.situations.isNotEmpty) ...[
                        const SizedBox(height: 22),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.situations
                              .map((item) => Chip(label: Text(item)))
                              .toList(),
                        ),
                      ],
                      const SizedBox(height: 24),
                      Text(
                        '한 줄 메모',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        entry.note.isEmpty ? '남긴 메모가 없어요.' : entry.note,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Icon(
                            entry.isSample
                                ? Icons.dataset_outlined
                                : Icons.cloud_done_outlined,
                            size: 18,
                            color: AppColors.muted,
                          ),
                          const SizedBox(width: 7),
                          Text(
                            entry.isSample ? '예시 기록' : 'json-server에 저장된 기록',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.muted),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (context) => RecordScreen(initialEntry: entry),
                    ),
                  );
                },
                icon: const Icon(Icons.edit_outlined),
                label: const Text('이 기록 수정하기'),
              ),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  '수정 결과는 PATCH 요청으로 서버와 기록 목록에 함께 반영됩니다.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
