import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/app_data.dart';
import 'models/mood_entry.dart';
import 'screens/design_lab_screen.dart';
import 'screens/history_screen.dart';
import 'screens/record_detail_screen.dart';
import 'screens/record_screen.dart';
import 'screens/report_screen.dart';
import 'screens/today_screen.dart';
import 'viewmodels/mood_app_view_model.dart';
import 'widgets/common_widgets.dart';

class MaeumteumShell extends StatefulWidget {
  const MaeumteumShell({
    super.key,
    required this.onReload,
    required this.onDemoChanged,
    required this.now,
  });

  final Future<void> Function() onReload;
  final Future<void> Function(DemoStatus status) onDemoChanged;
  final DateTime Function() now;

  @override
  State<MaeumteumShell> createState() => _MaeumteumShellState();
}

class _MaeumteumShellState extends State<MaeumteumShell> {
  int _selectedIndex = 0;

  Future<void> _openRecord(
    BuildContext context, {
    MoodEntry? initialEntry,
    int? moodId,
    Set<String> situations = const {},
  }) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (context) => RecordScreen(
          initialEntry: initialEntry,
          initialMoodId: moodId,
          initialSituations: situations,
          now: widget.now,
        ),
      ),
    );
  }

  Future<void> _openDetail(BuildContext context, MoodEntry entry) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (context) => RecordDetailScreen(recordId: entry.id),
      ),
    );
  }

  Future<void> _openDesignLab(BuildContext context) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (context) => const DesignLabScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MoodAppViewModel>();
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        titleSpacing: 22,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.eco_outlined,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '마음틈',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontSize: 20),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Center(
              child: Text(
                viewModel.dataModeLabel,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: '디자인 실험실',
            onPressed: () => _openDesignLab(context),
            icon: const Icon(Icons.science_outlined),
          ),
          DemoMenu(
            currentLabel: viewModel.dataModeLabel,
            onSelected: widget.onDemoChanged,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          TodayScreen(
            now: widget.now,
            onStartRecord: (context, moodId, situations) {
              return _openRecord(
                context,
                initialEntry: viewModel.todayEntry,
                moodId: moodId,
                situations: situations,
              );
            },
          ),
          HistoryScreen(
            now: widget.now,
            onOpenRecord: (entry) => _openDetail(context, entry),
          ),
          const ReportScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today),
            label: '오늘',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: '기록',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: '리포트',
          ),
        ],
      ),
    );
  }
}
