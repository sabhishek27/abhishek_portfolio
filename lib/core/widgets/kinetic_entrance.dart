import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Staggered upward kinetic entrance animation matching `kineticEnter` in CSS.
/// Automatically respects `MediaQuery.disableAnimationsOf(context)`.
class KineticEntrance extends StatefulWidget {
  const KineticEntrance({
    required this.child,
    this.delay = Duration.zero,
    this.offsetY = 10.0,
    super.key,
  });

  final Widget child;
  final Duration delay;
  final double offsetY;

  @override
  State<KineticEntrance> createState() => _KineticEntranceState();
}

class _KineticEntranceState extends State<KineticEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppSpacing.surfaceEnterDuration,
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: AppSpacing.surfaceEnterCurve,
    );
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _slide = Tween<Offset>(
      begin: Offset(0, widget.offsetY),
      end: Offset.zero,
    ).animate(curved);

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: _slide.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Subtle continuous floating animation (`floatSlow` 4.5s ease-in-out infinite).
class FloatSlowMotion extends StatefulWidget {
  const FloatSlowMotion({
    required this.child,
    this.amplitude = 5.0,
    super.key,
  });

  final Widget child;
  final double amplitude;

  @override
  State<FloatSlowMotion> createState() => _FloatSlowMotionState();
}

class _FloatSlowMotionState extends State<FloatSlowMotion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _offsetY;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2250),
    )..repeat(reverse: true);
    _offsetY = Tween<double>(begin: 0, end: -widget.amplitude).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return widget.child;
    }
    return AnimatedBuilder(
      animation: _offsetY,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _offsetY.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
