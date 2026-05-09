// ---------------------------------------------------------------------------
// progress_bar.dart
// ---------------------------------------------------------------------------
// Shows which question the user is on (e.g. "Question 3 of 15") with an
// animated LinearProgressIndicator beneath it.
// The AnimatedSwitcher on the count text provides a subtle slide transition
// when the question number changes.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:quiz_app/core/theme/app_theme.dart';

class QuizProgressBar extends StatelessWidget {
  /// Current question's 1-based index (for display).
  final int current;

  /// Total number of questions.
  final int total;

  /// Progress value [0.0 – 1.0].
  final double value;

  const QuizProgressBar({
    super.key,
    required this.current,
    required this.total,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label row ──────────────────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question $current of $total',
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            // Animated percentage text
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                '${(value * 100).round()}%',
                key: ValueKey(value),
                style: const TextStyle(
                  color: AppTheme.primaryLight,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // ── Animated progress track ────────────────────────────────────────
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOut,
            builder: (_, v, __) => LinearProgressIndicator(
              value: v,
              minHeight: 8,
              backgroundColor: AppTheme.surfaceLight,
              valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
            ),
          ),
        ),
      ],
    );
  }
}
