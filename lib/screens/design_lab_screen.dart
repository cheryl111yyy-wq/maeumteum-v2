import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class DesignLabScreen extends StatefulWidget {
  const DesignLabScreen({super.key});

  @override
  State<DesignLabScreen> createState() => _DesignLabScreenState();
}

class _DesignLabScreenState extends State<DesignLabScreen> {
  bool _honestReminder = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('디자인 실험실')),
      body: ResponsivePage(
        maxWidth: 920,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '다크패턴 비교',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '미리 체크된 선택 1개를 학습용으로 표시하고, 같은 목적의 정직한 선택과 나란히 비교합니다.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 22),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cards = [
                    _PatternCard(
                      label: '다크패턴 예시',
                      title: '주간 알림',
                      description: '선택을 미리 켜 두고, 해제 방법을 눈에 띄지 않게 만든 예시입니다.',
                      checked: true,
                      enabled: false,
                      warning: true,
                    ),
                    _PatternCard(
                      label: '정직한 버전',
                      title: '주간 알림 받기',
                      description: '기본값은 꺼짐이며, 원할 때 직접 선택하고 언제든 해제할 수 있습니다.',
                      checked: _honestReminder,
                      enabled: true,
                      warning: false,
                      onChanged: (value) {
                        setState(() => _honestReminder = value);
                      },
                    ),
                  ];
                  if (constraints.maxWidth >= 720) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: cards[0]),
                        const SizedBox(width: 16),
                        Expanded(child: cards[1]),
                      ],
                    );
                  }
                  return Column(
                    children: [cards[0], const SizedBox(height: 14), cards[1]],
                  );
                },
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '무엇이 사용자를 속이나',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '사전 선택과 낮은 대비는 사용자가 원하지 않는 알림에 동의했다고 착각하게 만듭니다. 마음틈 v2는 학습용 예시를 메뉴 뒤에 숨기고, 실제 제품 흐름에는 정직한 기본값만 사용합니다.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Icon(
                        reduceMotion
                            ? Icons.motion_photos_off_outlined
                            : Icons.animation_outlined,
                        color: AppColors.lavender,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          reduceMotion
                              ? '기기에서 동작 줄이기가 켜져 있어 감정 선택 애니메이션이 즉시 바뀝니다.'
                              : '기기에서 동작 줄이기를 켜면 감정 선택 애니메이션이 0ms로 바뀝니다.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PatternCard extends StatelessWidget {
  const _PatternCard({
    required this.label,
    required this.title,
    required this.description,
    required this.checked,
    required this.enabled,
    required this.warning,
    this.onChanged,
  });

  final String label;
  final String title;
  final String description;
  final bool checked;
  final bool enabled;
  final bool warning;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: warning ? AppColors.palePeach : AppColors.paleSage,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: checked,
              onChanged: enabled && onChanged != null
                  ? (value) => onChanged!(value ?? false)
                  : null,
              title: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              subtitle: Text(
                description,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
