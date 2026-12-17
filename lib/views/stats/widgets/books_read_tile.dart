import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/reading_log_controller.dart';
import '../../../services/database.dart';
import '../../../l10n/l10n_extension.dart';
import 'stats_period.dart';

/// Reads finished in a period. Each finished read counts (a reread is
/// another book read); partial rereads of some sections do not.
class BooksReadTile extends ConsumerWidget {
  final StatWidgetConfig config;
  const BooksReadTile({super.key, required this.config});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final live = liveStatConfig(ref, config);
    final period = StatsPeriod.fromConfig(live.config, fallback: StatsPeriod.thisYear);
    final count = ref.watch(allReadHistoryProvider).value
        ?.where((h) => h.finishedAt != null && h.sections == null && period.contains(h.finishedAt!))
        .length;

    return PeriodNumberTile(
      title: context.l10n.statsBooksReadTitle,
      icon: Icons.task_alt,
      value: count == null ? '…' : '$count',
      caption: context.l10n.statsBooksReadSub,
      config: live,
      period: period,
    );
  }
}
