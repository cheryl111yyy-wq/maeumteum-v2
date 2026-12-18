import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/mood_repository.dart';
import 'models/app_data.dart';
import 'shell.dart';
import 'theme/app_theme.dart';
import 'viewmodels/mood_app_view_model.dart';
import 'widgets/common_widgets.dart';

void main() {
  runApp(MaeumteumApp(viewModel: MoodAppViewModel(HttpMoodRepository())));
}

class MaeumteumApp extends StatelessWidget {
  const MaeumteumApp({super.key, required this.viewModel, this.now});

  final MoodAppViewModel viewModel;
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: _MaeumteumMaterialApp(now: now ?? DateTime.now),
    );
  }
}

class _MaeumteumMaterialApp extends StatefulWidget {
  const _MaeumteumMaterialApp({required this.now});

  final DateTime Function() now;

  @override
  State<_MaeumteumMaterialApp> createState() => _MaeumteumMaterialAppState();
}

class _MaeumteumMaterialAppState extends State<_MaeumteumMaterialApp> {
  late Future<void> _loadFuture;

  @override
  void initState() {
    super.initState();
    _loadFuture = Future<void>.value();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _runLoad(context.read<MoodAppViewModel>().load());
    });
  }

  Future<void> _runLoad(Future<void> future) async {
    setState(() {
      _loadFuture = future;
    });
    await future;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MoodAppViewModel>();
    return MaterialApp(
      title: '마음틈',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: FutureBuilder<void>(
        future: _loadFuture,
        builder: (context, snapshot) {
          if (viewModel.loadState == AppLoadState.success &&
              viewModel.data != null) {
            return MaeumteumShell(
              now: widget.now,
              onReload: () => _runLoad(viewModel.load()),
              onDemoChanged: (status) => _runLoad(viewModel.loadDemo(status)),
            );
          }
          return Scaffold(
            appBar: AppBar(title: const Text('마음틈')),
            body: AppStateView(
              state: viewModel.loadState,
              errorMessage: viewModel.errorMessage,
              onRetry: () => _runLoad(viewModel.load()),
            ),
          );
        },
      ),
    );
  }
}
