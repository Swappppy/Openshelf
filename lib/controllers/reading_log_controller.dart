import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../services/database.dart';
import 'database_provider.dart';

class ReadingLogController extends Notifier<void> {
  @override
  void build() {}

  Future<void> logPages(
    int bookId,
    int delta, {
    List<String>? sections,
    DateTime? date,
    int? readNumber,
    bool backfill = false,
    ReadingMedium medium = ReadingMedium.text,
    int? startPosition,
  }) async {
    if (delta == 0) return;

    final db = ref.read(databaseProvider);
    final targetDate = date ?? DateTime.now();
    final logDate = DateTime(targetDate.year, targetDate.month, targetDate.day);

    // Check if an entry for this book, day, readNumber, and isBackfill already exists
    final existing = await (db.logDao.select(db.logDao.readingLog)
          ..where((l) =>
              l.bookId.equals(bookId) &
              l.date.equals(logDate) &
              l.isBackfill.equals(backfill) &
              l.medium.equalsValue(medium) &
              (readNumber != null ? l.readNumber.equals(readNumber) : l.readNumber.isNull()))
          ..orderBy([(l) => OrderingTerm.desc(l.id)])
          ..limit(1))
        .getSingleOrNull();

    // Same-day entries are merged only when this one continues where the
    // previous one ended. A jump (e.g. resuming after the other medium
    // covered a stretch) starts a new entry, so each row stays one run.
    final continues = existing == null ||
        startPosition == null ||
        existing.startPosition == null ||
        startPosition == existing.startPosition! + existing.pagesRead;

    if (existing != null && continues) {
      final newPages = (existing.pagesRead + delta).clamp(0, 999999);
      
      // Merge section labels
      List<String>? updatedSections = existing.sections;
      if (sections != null && sections.isNotEmpty) {
        final List<String> current = updatedSections ?? [];
        final newSet = {...current, ...sections};
        updatedSections = newSet.toList();
      }

      await db.logDao.updateLog(
        existing.copyWith(
          pagesRead: newPages,
          sections: Value(updatedSections),
        ),
      );
    } else {
      if (delta <= 0) return;
      
      List<String>? finalSections;
      if (sections != null && sections.isNotEmpty) {
        finalSections = sections.toSet().toList();
      }

      await db.logDao.insertLog(
        ReadingLogCompanion.insert(
          bookId: bookId,
          date: logDate,
          pagesRead: delta,
          sections: Value(finalSections),
          readNumber: Value(readNumber),
          isBackfill: Value(backfill),
          medium: Value(medium),
          startPosition: Value(startPosition),
        ),
      );
    }
  }
}

final readingLogControllerProvider = NotifierProvider<ReadingLogController, void>(
  ReadingLogController.new,
);

final readingStreakProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  return db.logDao.watchLogs().map((logs) {
    if (logs.isEmpty) return 0;

    final activeDates = logs
        .where((l) => l.pagesRead > 0)
        .map((l) => DateTime(l.date.year, l.date.month, l.date.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    if (activeDates.isEmpty) return 0;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (activeDates.first != today && activeDates.first != yesterday) {
      return 0;
    }

    int streak = 0;
    DateTime current = activeDates.first;

    for (final date in activeDates) {
      if (date == current) {
        streak++;
        current = current.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  });
});

final totalPagesReadProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  
  return db.readHistoryDao.watchAllHistory().map((history) {
    return history.fold(0, (sum, h) => sum + h.progress);
  });
});

final dailyReadingProvider = StreamProvider<Map<DateTime, int>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.logDao.watchLogs().map((logs) {
    final Map<DateTime, int> daily = {};
    // Pages only: audio entries hold seconds.
    for (final l in logs.where((l) => l.medium == ReadingMedium.text)) {
      final day = DateTime(l.date.year, l.date.month, l.date.day);
      daily[day] = (daily[day] ?? 0) + l.pagesRead;
    }
    return daily;
  });
});

/// Every read of every book (period stats).
final allReadHistoryProvider = StreamProvider<List<ReadHistoryData>>((ref) {
  return ref.watch(databaseProvider).readHistoryDao.watchAllHistory();
});

/// Every reading log entry (period stats).
final allReadingLogsProvider = StreamProvider<List<ReadingLogData>>((ref) {
  return ref.watch(databaseProvider).logDao.watchLogs();
});

/// Seconds listened across every read (audio counterpart of [totalPagesReadProvider]).
final totalListeningSecondsProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  return db.readHistoryDao.watchAllHistory().map((history) {
    return history.fold(0, (sum, h) => sum + h.audioProgress);
  });
});

/// Seconds listened per day (audio counterpart of [dailyReadingProvider]).
final dailyListeningProvider = StreamProvider<Map<DateTime, int>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.logDao.watchLogs().map((logs) {
    final Map<DateTime, int> daily = {};
    for (final l in logs.where((l) => l.medium == ReadingMedium.audio)) {
      final day = DateTime(l.date.year, l.date.month, l.date.day);
      daily[day] = (daily[day] ?? 0) + l.pagesRead;
    }
    return daily;
  });
});

/// Daily activity of both media: pages read and seconds listened per day.
final dailyActivityProvider = StreamProvider<Map<DateTime, ({int pages, int seconds})>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.logDao.watchLogs().map((logs) {
    final daily = <DateTime, ({int pages, int seconds})>{};
    for (final l in logs) {
      if (l.pagesRead <= 0) continue;
      final day = DateTime(l.date.year, l.date.month, l.date.day);
      final cur = daily[day] ?? (pages: 0, seconds: 0);
      daily[day] = l.medium == ReadingMedium.audio
          ? (pages: cur.pages, seconds: cur.seconds + l.pagesRead)
          : (pages: cur.pages + l.pagesRead, seconds: cur.seconds);
    }
    return daily;
  });
});

/// Log entries of one book (used to draw covered runs in mixed mode).
final bookLogsProvider = StreamProvider.family<List<ReadingLogData>, int>((ref, bookId) {
  return ref.watch(databaseProvider).logDao.watchLogForBook(bookId);
});
