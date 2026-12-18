import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../controllers/tips_controller.dart';
import '../../l10n/l10n_extension.dart';
import '../../models/tips.dart';
import 'tip_texts.dart';

/// What a tip may do around being shown, beyond pointing at its control.
class TipHooks {
  /// Runs before the tip shows, to bring its control on screen (open the
  /// search panel…). The control need not exist until this has run.
  final Future<void> Function()? prepare;

  /// Runs when the tour leaves the tip, however it leaves (next, skip, back),
  /// to undo [prepare]. Consecutive tips that share the same [cleanup]
  /// (the same function: tear-offs of one method on one object compare
  /// equal) are a group: it runs once, on leaving the
  /// last of them, so the panel they walk through stays open between them.
  final VoidCallback? cleanup;

  /// Runs after the tour closes, when the user moved on from this tip with
  /// "Next" (opens the sheet the next tips are about). A tip with [then] ends
  /// its tour, so it goes last on its screen.
  final VoidCallback? then;

  const TipHooks({this.prepare, this.cleanup, this.then});
}

/// Wraps a screen and runs its contextual tour (issue #69, phase 2) the
/// first time the screen is shown with tips pending.
///
/// [targets] maps each tip of the screen to the [GlobalKey] of the control
/// it points at. A tip whose control is not on screen (an empty list, a
/// section the book doesn't have) is left for a later visit, not marked
/// seen, unless its [hooks] can bring the control up.
class TipTourHost extends ConsumerStatefulWidget {
  final TipScreen screen;
  final Map<TipId, GlobalKey> targets;
  final Map<TipId, TipHooks> hooks;

  /// Whether the screen is visible and free for a tour right now (its tab
  /// is selected, no selection or search panel is open…).
  final bool active;
  final Widget child;

  const TipTourHost({
    super.key,
    required this.screen,
    required this.targets,
    required this.child,
    this.hooks = const {},
    this.active = true,
  });

  @override
  ConsumerState<TipTourHost> createState() => _TipTourHostState();
}

class _TipTourHostState extends ConsumerState<TipTourHost> {
  /// One tour per visit: set once this host has shown one in this visit.
  bool _shown = false;
  Timer? _timer;

  /// The screen went inactive while a tour ran: one of its tips opened
  /// something (the search panel). Coming back from that is not a new visit,
  /// or closing the tour with Back would start it again.
  bool _hiddenByTour = false;

  @override
  void didUpdateWidget(TipTourHost old) {
    super.didUpdateWidget(old);
    // Coming back to the screen (its tab selected again, the search panel
    // closed…) is a new visit: tips still pending may show then.
    if (old.active && !widget.active && TipTour.isRunning) _hiddenByTour = true;
    if (!old.active && widget.active) {
      if (_hiddenByTour) {
        _hiddenByTour = false;
      } else {
        _shown = false;
      }
    }
    // A control appeared or changed (the first book, shelf or widget was
    // added): the tips that were waiting for it may show right away.
    if (!_sameTargets(old.targets, widget.targets)) _shown = false;
  }

  static bool _sameTargets(Map<TipId, GlobalKey> a, Map<TipId, GlobalKey> b) =>
      a.length == b.length && a.entries.every((e) => b[e.key] == e.value);

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Tips turned on or reset (the "What's new" sheet, Settings) or the
    // sheet closed: the screen's tour may start now, not on the next visit.
    ref.watch(tipsControllerProvider);
    _schedule();
    return widget.child;
  }

  void _schedule() {
    if (_shown || (_timer?.isActive ?? false) || !widget.active) return;
    // After the route transition and the first data frame.
    _timer = Timer(const Duration(milliseconds: 600), () {
      if (mounted) _maybeStart();
    });
  }

  Future<void> _maybeStart() async {
    if (_shown || !widget.active || TipTour.isRunning) return;
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return; // a dialog or sheet is open
    if (MediaQuery.viewInsetsOf(context).bottom > 0) return; // keyboard open

    final tips = ref.read(tipsControllerProvider.notifier).pending(widget.screen);
    final steps = [
      for (final t in tips)
        if (widget.targets[t] != null &&
            (widget.targets[t]!.currentContext != null || widget.hooks[t]?.prepare != null))
          TipStep(t, widget.targets[t]!, widget.hooks[t]),
    ];
    if (steps.isEmpty) return;

    _shown = true;
    await TipTour.show(context, ref, steps);
  }
}

class TipStep {
  final TipId tip;
  final GlobalKey key;
  final TipHooks? hooks;
  const TipStep(this.tip, this.key, [this.hooks]);

  /// Whether this step can show: its control is there, or can be brought up.
  bool get available => key.currentContext != null || hooks?.prepare != null;
}

class TipTour {
  static bool _running = false;
  static bool get isRunning => _running;

  /// A test that ends with a tour still open never sees [show] return, and
  /// the next test would find a tour "running": call this in setUp.
  @visibleForTesting
  static void resetForTest() => _running = false;

  /// Shows [steps] one after another over the current screen. Each tip shown
  /// is marked seen; "Skip tips" turns tips off altogether.
  static Future<void> show(BuildContext context, WidgetRef ref, List<TipStep> steps) async {
    if (_running || steps.isEmpty) return;
    _running = true;
    TipStep? continueWith;
    try {
      continueWith = await Navigator.of(context, rootNavigator: true).push(PageRouteBuilder<TipStep>(
        opaque: false,
        barrierDismissible: false,
        transitionDuration: const Duration(milliseconds: 200),
        reverseTransitionDuration: const Duration(milliseconds: 150),
        pageBuilder: (_, _, _) => _TipOverlay(
          steps: steps,
          onSeen: (tip) => ref.read(tipsControllerProvider.notifier).markSeen([tip]),
          onSkipAll: () => ref.read(tipsControllerProvider.notifier).setEnabled(false),
        ),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
      ));
    } finally {
      _running = false;
    }
    continueWith?.hooks?.then?.call();
  }
}

class _TipOverlay extends StatefulWidget {
  final List<TipStep> steps;
  final void Function(TipId) onSeen;
  final VoidCallback onSkipAll;

  const _TipOverlay({required this.steps, required this.onSeen, required this.onSkipAll});

  @override
  State<_TipOverlay> createState() => _TipOverlayState();
}

class _TipOverlayState extends State<_TipOverlay> {
  int _index = -1;
  Rect? _rect;
  bool _busy = false;

  /// The step whose [TipHooks.prepare] ran and whose cleanup is still due.
  TipStep? _prepared;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _goTo(0));
  }

  @override
  void dispose() {
    // Back button: undo the open step once the tree is unlocked again.
    if (_prepared != null) scheduleMicrotask(_cleanup);
    super.dispose();
  }

  void _cleanup() {
    final prepared = _prepared;
    _prepared = null;
    prepared?.hooks?.cleanup?.call();
  }

  /// Moves to the next step whose control can be found, bringing it up and
  /// scrolling it into view first; closes the tour when none is left.
  Future<void> _goTo(int from) async {
    if (_busy) return;
    _busy = true;
    try {
      for (var i = from; i < widget.steps.length; i++) {
        final step = widget.steps[i];
        // Leaving a group of tips: undo what it brought up.
        if (_prepared != null && _prepared!.hooks?.cleanup != step.hooks?.cleanup) {
          _cleanup();
        }
        final prepare = step.hooks?.prepare;
        if (prepare != null) {
          await prepare();
          _prepared = step;
          // Let the control appear and settle (panels animate in).
          await Future<void>.delayed(const Duration(milliseconds: 350));
          if (!mounted) return;
        }
        final target = step.key.currentContext;
        if (target == null || !target.mounted) {
          _cleanup();
          continue;
        }
        await Scrollable.ensureVisible(target, alignment: 0.3, duration: const Duration(milliseconds: 250));
        if (!mounted) return;
        final rect = _rectOf(step.key);
        if (rect == null) {
          _cleanup();
          continue;
        }
        setState(() {
          _index = i;
          _rect = rect;
        });
        widget.onSeen(step.tip);
        return;
      }
      _cleanup();
      if (mounted) Navigator.of(context).pop();
    } finally {
      _busy = false;
    }
  }

  /// "Next", or a tap on the dim area. A tip that leads somewhere (a sheet
  /// with its own tips) closes the tour and goes there.
  void _advance() {
    if (_busy) return;
    final step = widget.steps[_index];
    if (step.hooks?.then != null) {
      _cleanup();
      Navigator.of(context).pop(step);
    } else {
      _goTo(_index + 1);
    }
  }

  static Rect? _rectOf(GlobalKey key) {
    final box = key.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  /// Follows the control when the layout changes (rotation, resize).
  void _trackTarget() {
    if (_index < 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _busy) return;
      final rect = _rectOf(widget.steps[_index].key);
      if (rect != null && rect != _rect) setState(() => _rect = rect);
    });
  }

  @override
  Widget build(BuildContext context) {
    final rect = _rect;
    if (_index < 0 || rect == null) return const SizedBox.expand();
    _trackTarget();

    final step = widget.steps[_index];
    final last = step.hooks?.then == null &&
        widget.steps.skip(_index + 1).every((s) => !s.available);
    final media = MediaQuery.of(context);
    final screen = media.size;
    final hole = rect.inflate(6);
    final theme = Theme.of(context);

    // The bubble goes on the roomier side of the control. When neither side
    // has room (a big control on a small phone), it sits at the bottom over
    // the control; its text scrolls in any case (issue #5).
    const gap = 12.0, minRoom = 140.0;
    final above = hole.top - media.padding.top - gap;
    final below = screen.height - hole.bottom - media.padding.bottom - gap;
    final double? bubbleTop;
    final double? bubbleBottom;
    final double maxHeight;
    if (below >= minRoom || above >= minRoom) {
      if (below >= above) {
        bubbleTop = hole.bottom + gap;
        bubbleBottom = null;
        maxHeight = below - gap;
      } else {
        bubbleTop = null;
        bubbleBottom = screen.height - hole.top + gap;
        maxHeight = above - gap;
      }
    } else {
      bubbleTop = null;
      bubbleBottom = media.padding.bottom + 16;
      maxHeight = screen.height * 0.5;
    }
    final width = math.min(screen.width - 32, 400.0);

    // Back closes the tour; the tips already shown stay seen.
    return Stack(
      children: [
        // Blocks the screen below; a tap on the dim area moves on.
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _advance,
            child: CustomPaint(painter: _DimPainter(hole: hole, color: Colors.black.withValues(alpha: 0.6))),
          ),
        ),
        Positioned(
          left: (screen.width - width) / 2,
          width: width,
          top: bubbleTop,
          bottom: bubbleBottom,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: math.max(maxHeight, 120)),
            child: Material(
              elevation: 6,
              borderRadius: BorderRadius.circular(16),
              color: theme.colorScheme.surfaceContainerHigh,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(right: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(step.tip.title(context),
                                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(step.tip.text(context), style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      overflowAlignment: OverflowBarAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            widget.onSkipAll();
                            _cleanup();
                            Navigator.of(context).pop();
                          },
                          child: Text(context.l10n.tipSkipAll),
                        ),
                        FilledButton(
                          onPressed: _advance,
                          child: Text(last ? context.l10n.tipDone : context.l10n.tipNext),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The dim layer with a rounded hole over the control a tip points at.
class _DimPainter extends CustomPainter {
  final Rect hole;
  final Color color;
  const _DimPainter({required this.hole, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addRRect(RRect.fromRectAndRadius(hole, const Radius.circular(12))),
    );
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_DimPainter old) => old.hole != hole || old.color != color;
}
