import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/mood_entry.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils.dart';
import '../viewmodels/mood_app_view_model.dart';
import '../widgets/common_widgets.dart';
import '../widgets/selectors.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen({
    super.key,
    this.initialEntry,
    this.initialMoodId,
    this.initialSituations = const {},
    this.now,
  });

  final MoodEntry? initialEntry;
  final int? initialMoodId;
  final Set<String> initialSituations;
  final DateTime Function()? now;

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  final _formKey = GlobalKey<FormState>();
  late int? _selectedMoodId;
  late final Set<String> _selectedSituations;
  late final TextEditingController _noteController;
  bool _saving = false;

  bool get _isEditing => widget.initialEntry != null;

  @override
  void initState() {
    super.initState();
    _selectedMoodId = widget.initialEntry?.moodId ?? widget.initialMoodId;
    _selectedSituations = {
      ...(widget.initialEntry?.situations ?? widget.initialSituations),
    };
    _noteController = TextEditingController(
      text: widget.initialEntry?.note ?? '',
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _completeRecord() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final viewModel = context.read<MoodAppViewModel>();
    final data = viewModel.data;
    if (data == null) return;

    final mood = data.moods.firstWhere((item) => item.id == _selectedMoodId);
    final now = (widget.now ?? DateTime.now)();
    final entry = MoodEntry(
      id: widget.initialEntry?.id ?? 'local-${now.microsecondsSinceEpoch}',
      date: widget.initialEntry?.date ?? apiDate(now),
      moodId: mood.id,
      moodLabel: mood.label,
      moodEmoji: mood.emoji,
      situations: _selectedSituations.toList(growable: false),
      note: _noteController.text.trim(),
      isSample: widget.initialEntry?.isSample ?? false,
    );

    setState(() => _saving = true);
    try {
      await viewModel.saveRecord(entry);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('저장하지 못했어요. 다시 시도해 주세요.\n$error')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MoodAppViewModel>();
    final data = viewModel.data!;
    final date =
        widget.initialEntry?.date ?? apiDate((widget.now ?? DateTime.now)());

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? '기록 수정' : '기록하기'),
        centerTitle: false,
      ),
      body: ResponsivePage(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.muted),
                ),
                const SizedBox(height: 6),
                Text(
                  _isEditing ? '오늘의 마음을 고쳐볼까요?' : '오늘의 마음을 남겨볼까요?',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  '필요한 만큼만 적어도 괜찮아요.',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.muted),
                ),
                const SizedBox(height: 28),
                SectionHeader(
                  title: '1. 오늘의 마음',
                  trailing: Text(
                    '필수',
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: AppColors.lavender),
                  ),
                ),
                const SizedBox(height: 12),
                FormField<int>(
                  initialValue: _selectedMoodId,
                  validator: (_) =>
                      _selectedMoodId == null ? '감정을 하나 선택해 주세요.' : null,
                  builder: (field) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MoodSelector(
                          moods: data.moods,
                          selectedMoodId: _selectedMoodId,
                          onChanged: (id) {
                            setState(() => _selectedMoodId = id);
                            field.didChange(id);
                          },
                        ),
                        if (field.hasError) ...[
                          const SizedBox(height: 8),
                          Text(
                            field.errorText!,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.peach),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: 28),
                SectionHeader(
                  title: '2. 오늘의 상황',
                  trailing: Text(
                    '선택',
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: AppColors.muted),
                  ),
                ),
                const SizedBox(height: 12),
                SituationSelector(
                  situations: data.situations,
                  selected: _selectedSituations,
                  onChanged: (value) {
                    setState(() {
                      if (!_selectedSituations.remove(value)) {
                        _selectedSituations.add(value);
                      }
                    });
                  },
                ),
                const SizedBox(height: 28),
                SectionHeader(
                  title: '3. 한 줄 메모',
                  trailing: Text(
                    '선택',
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: AppColors.muted),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _noteController,
                  minLines: 3,
                  maxLines: 5,
                  maxLength: 120,
                  decoration: const InputDecoration(
                    hintText: '기억하고 싶은 순간을 짧게 적어보세요.',
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _saving ? null : _completeRecord,
                  icon: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.cloud_done_outlined),
                  label: Text(_saving ? '저장 중...' : '서버에 저장하기'),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    '저장한 기록은 json-server에 남아 앱을 다시 열어도 유지됩니다.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.muted),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
