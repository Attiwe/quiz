// ---------------------------------------------------------------------------
// timer_widget.dart
// ---------------------------------------------------------------------------
// Circular countdown timer using a CustomPainter arc that shrinks as time
// runs out. The colour shifts from primary to timerLow to red to signal
// urgency. An AnimatedBuilder drives repaints every time the ViewModel
// notifies (i.e., every second).
// ---------------------------------------------------------------------------

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:quiz_app/core/constants/app_constants.dart';
import 'package:quiz_app/core/theme/app_theme.dart';

class TimerWidget extends StatelessWidget {
  /// Remaining time in seconds.
  final int secondsLeft;

  /// [0.0 – 1.0] fraction of time remaining (1.0 = full, 0.0 = expired).
  final double fraction;

  const TimerWidget({
    super.key,
    required this.secondsLeft,
    required this.fraction,
  });

  /// Interpolates arc colour based on remaining fraction.
  Color get _arcColor {
    if (fraction > 0.5) return AppTheme.primary;
    if (fraction > 0.25) return AppTheme.timerLow;
    return AppTheme.wrong;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      height: 72,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ── Animated arc ────────────────────────────────────────────────
          TweenAnimationBuilder<double>(
            tween: Tween(begin: fraction, end: fraction),
            duration: const Duration(milliseconds: 800),
            builder: (_, f, __) => CustomPaint(
              size: const Size(72, 72),
              painter: _TimerArcPainter(fraction: f, color: _arcColor),
            ),
          ),

          // ── Seconds count ─────────────────────────────────────────────
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, anim) =>
                ScaleTransition(scale: anim, child: child),
            child: Text(
              '$secondsLeft',
              key: ValueKey(secondsLeft),
              style: TextStyle(
                color: _arcColor,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Custom Painter ──────────────────────────────────────────────────────────
class _TimerArcPainter extends CustomPainter {
  final double fraction;
  final Color color;

  _TimerArcPainter({required this.fraction, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 5;

    // ── Background track ────────────────────────────────────────────────
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppTheme.surfaceLight
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );

    // ── Progress arc ─────────────────────────────────────────────────────
    const startAngle = -math.pi / 2; // 12 o'clock
    final sweepAngle  = 2 * math.pi * fraction;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_TimerArcPainter old) =>
      old.fraction != fraction || old.color != color;
}
