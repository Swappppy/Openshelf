import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;
import '../../../controllers/stats_controller.dart';
import '../../../services/database.dart';
import '../../../l10n/l10n_extension.dart';
import 'widget_header.dart';

/// Time range a stats widget aggregates over, stored in the widget config
/// under `period` (same keys as the read list widget).
enum StatsPeriod {
  allTime('all_time'),
  thisMonth('this_month'),
  last3Months('last_3_months'),
  thisYear('this_year'),
  last3Years('last_3_years');

  final String key;
  const StatsPeriod(this.key);

  /// Whether [date] (a day) falls in this period, counted from today.
  bool contains(DateTime date) {
    final now = DateTime.now();
    final day = DateTime(date.year, date.month, date.day);
    return switch (this) {
      StatsPeriod.allTime => true,
      StatsPeriod.thisMonth => day.year == now.year && day.month == now.month,
      StatsPeriod.last3Months => !day.isBefore(DateTime(now.year, now.month - 3, now.day)),
      StatsPeriod.thisYear => day.year == now.year,
      StatsPeriod.last3Years => day.year >= now.year - 3,
    };
  }

  String label(BuildContext context) => switch (this) {
        StatsPeriod.allTime => context.l10n.statsRangeAllTime,
        StatsPeriod.thisMonth => context.l10n.statsRangeThisMonth,
        StatsPeriod.last3Months => context.l10n.statsRangeLast3Months,
        StatsPeriod.thisYear => context.l10n.statsRangeThisYear,
        StatsPeriod.last3Years => context.l10n.statsRangeLast3Years,
      };

  static StatsPeriod fromConfig(String? config, {StatsPeriod fallback = StatsPeriod.allTime}) {
    if (config == null) return fallback;
    try {
      final key = (jsonDecode(config) as Map<String, dynamic>)['period'];
      return StatsPeriod.values.firstWhere((p) => p.key == key, orElse: () => fallback);
    } catch (_) {
      return fallback;
    }
  }
}

/// The live config of a widget (falls back to the one it was built with).
StatWidgetConfig liveStatConfig(WidgetRef ref, StatWidgetConfig config) =>
    ref.watch(statWidgetConfigProvider(config.id)).value ?? config;

/// Writes [values] into the JSON config of [config], keeping its other keys;
/// a null value removes its key.
Future<void> updateStatConfig(WidgetRef ref, StatWidgetConfig config, Map<String, Object?> values) {
  final map = <String, dynamic>{};
  try {
    if (config.config != null) map.addAll(jsonDecode(config.config!) as Map<String, dynamic>);
  } catch (_) {}
  values.forEach((k, v) => v == null ? map.remove(k) : map[k] = v);
  return ref.read(statsControllerProvider.notifier).updateWidgetConfig(
        config.copyWith(config: Value(jsonEncode(map))),
      );
}

/// ⋮ menu that picks the period of a widget.
class StatsPeriodMenu extends ConsumerWidget {
  final StatWidgetConfig config;
  final StatsPeriod current;
  final double scale;

  const StatsPeriodMenu({super.key, required this.config, required this.current, this.scale = 1});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<StatsPeriod>(
      icon: Icon(Icons.more_vert, size: 16 * scale.clamp(1.0, 1.5), color: Colors.grey),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      onSelected: (p) => updateStatConfig(ref, config, {'period': p.key}),
      itemBuilder: (context) => [
        for (final p in StatsPeriod.values)
          CheckedPopupMenuItem(value: p, checked: p == current, child: Text(p.label(context))),
      ],
    );
  }
}

/// Layout shared by the single-number widgets with a period: header with the
/// period menu, the big number, its caption and the chosen period.
class PeriodNumberTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;
  final String caption;
  final StatWidgetConfig config;
  final StatsPeriod period;

  const PeriodNumberTile({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    required this.caption,
    required this.config,
    required this.period,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = (constraints.maxWidth / 158.0).clamp(1.0, 2.5);
        final small = theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.outline, fontSize: 10 * scale);
        return Padding(
          padding: EdgeInsets.all(12 * scale.clamp(1.0, 1.5)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetHeader(
                title: title,
                icon: icon,
                trailing: StatsPeriodMenu(config: config, current: period, scale: scale),
              ),
              const Spacer(),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  value,
                  style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 28 * scale),
                ),
              ),
              Text(caption, style: small, maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(
                period.label(context),
                style: small?.copyWith(color: theme.colorScheme.primary.withValues(alpha: 0.8)),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
            ],
          ),
        );
      },
    );
  }
}
