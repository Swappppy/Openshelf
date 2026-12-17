import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/books_controller.dart';
import '../../../controllers/reading_log_controller.dart';
import '../../../services/database.dart';
import '../../../l10n/l10n_extension.dart';
import 'stats_period.dart';

/// Average length of a book. Over all time it covers the whole library (as
/// before); over a period, the books whose read finished in it, each counted
/// once. Plain audiobooks have no pages and are left out.
class AvgPagesTile extends ConsumerWidget {
  final StatWidgetConfig config;
  const AvgPagesTile({super.key, required this.config});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final live = liveStatConfig(ref, config);
    final period = StatsPeriod.fromConfig(live.config);
    final books = ref.watch(allBooksProvider).value;
    final history = period == StatsPeriod.allTime ? const <ReadHistoryData>[] : ref.watch(allReadHistoryProvider).value;

    int? avg;
    if (books != null && history != null) {
      Iterable<Book> pool = books.where((b) => b.mediaType != MediaType.audio && (b.totalPages ?? 0) > 0);
      if (period != StatsPeriod.allTime) {
        final finished = {
          for (final h in history)
            if (h.finishedAt != null && h.sections == null && period.contains(h.finishedAt!)) h.bookId,
        };
        pool = pool.where((b) => finished.contains(b.id));
      }
      final list = pool.toList();
      avg = list.isEmpty ? 0 : (list.fold<int>(0, (s, b) => s + b.totalPages!) / list.length).round();
    }

    return PeriodNumberTile(
      title: context.l10n.statsAvgPagesTitle,
      icon: Icons.analytics,
      value: avg == null ? '…' : '$avg',
      caption: period == StatsPeriod.allTime ? context.l10n.statsAvgPagesSub : context.l10n.statsAvgPagesSubRead,
      config: live,
      period: period,
    );
  }
}
