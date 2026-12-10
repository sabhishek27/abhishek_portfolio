import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';

/// Smooth continuous horizontal marquee ticker displaying core tech stack tags.
/// Pauses on pointer hover and respects reduced-motion preferences.
class KineticTicker extends StatefulWidget {
  const KineticTicker({required this.items, super.key});

  final List<String> items;

  @override
  State<KineticTicker> createState() => _KineticTickerState();
}

class _KineticTickerState extends State<KineticTicker>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final ScrollController _scrollController = ScrollController();
  Duration _lastElapsed = Duration.zero;
  bool _hovering = false;

  static const double _pixelsPerSecond = 44.0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
  }

  void _onTick(Duration elapsed) {
    if (!mounted || _hovering || !_scrollController.hasClients) {
      _lastElapsed = elapsed;
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      return;
    }

    final deltaSeconds =
        (elapsed - _lastElapsed).inMicroseconds / Duration.microsecondsPerSecond;
    _lastElapsed = elapsed;

    if (deltaSeconds <= 0 || deltaSeconds > 0.2) return;

    final maxExtent = _scrollController.position.maxScrollExtent;
    if (maxExtent <= 0) return;

    final halfExtent = maxExtent / 2;
    var nextOffset =
        _scrollController.offset + _pixelsPerSecond * deltaSeconds;
    if (halfExtent > 0 && nextOffset >= halfExtent) {
      nextOffset -= halfExtent;
    }
    _scrollController.jumpTo(nextOffset);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final repeated = [...widget.items, ...widget.items, ...widget.items];

    return MouseRegion(
      onEnter: (_) => _hovering = true,
      onExit: (_) => _hovering = false,
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: tokens.glassSurface.withValues(alpha: 0.55),
              border: Border.symmetric(
                horizontal: BorderSide(color: tokens.glassBorder),
              ),
            ),
            child: SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              child: Row(
                children: [
                  for (var i = 0; i < repeated.length; i++) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterMd,
                      ),
                      child: Text(
                        repeated[i],
                        style: AppTypography.labelMd(
                          color: i.isEven
                              ? tokens.accentPrimary
                              : tokens.mutedText,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
