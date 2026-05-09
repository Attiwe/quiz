// ---------------------------------------------------------------------------
// answer_button.dart
// ---------------------------------------------------------------------------
// A reusable animated button for displaying a single answer option.
// Transitions between three visual states:
//   • Unselected  — default gradient card
//   • Correct     — green highlight with checkmark icon
//   • Wrong       — red highlight with cross icon
// The AnimatedContainer provides a smooth colour transition on state change.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:quiz_app/core/theme/app_theme.dart';

enum AnswerState { idle, correct, wrong }

class AnswerButton extends StatelessWidget {
  final String text;
  final int index;
  final AnswerState state;
  final VoidCallback? onTap;

  const AnswerButton({
    super.key,
    required this.text,
    required this.index,
    required this.state,
    this.onTap,
  });

  // Maps state to background and icon data.
  Color get _bgColor => switch (state) {
        AnswerState.correct => AppTheme.correct.withOpacity(0.25),
        AnswerState.wrong   => AppTheme.wrong.withOpacity(0.25),
        AnswerState.idle    => AppTheme.surfaceLight,
      };

  Color get _borderColor => switch (state) {
        AnswerState.correct => AppTheme.correct,
        AnswerState.wrong   => AppTheme.wrong,
        AnswerState.idle    => Colors.transparent,
      };

  IconData? get _icon => switch (state) {
        AnswerState.correct => Icons.check_circle_rounded,
        AnswerState.wrong   => Icons.cancel_rounded,
        AnswerState.idle    => null,
      };

  Color get _iconColor => switch (state) {
        AnswerState.correct => AppTheme.correct,
        AnswerState.wrong   => AppTheme.wrong,
        AnswerState.idle    => Colors.transparent,
      };

  /// Option prefix letters: A, B, C, D
  String get _prefix => String.fromCharCode('A'.codeUnitAt(0) + index);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: state == AnswerState.idle ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _borderColor, width: 2),
          boxShadow: state != AnswerState.idle
              ? [
                  BoxShadow(
                    color: _borderColor.withOpacity(0.4),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ]
              : [],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // ── Option letter badge ──────────────────────────────────────
            AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _borderColor == Colors.transparent
                    ? AppTheme.primary.withOpacity(0.2)
                    : _borderColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _borderColor == Colors.transparent
                      ? AppTheme.primary.withOpacity(0.5)
                      : _borderColor,
                ),
              ),
              child: Center(
                child: Text(
                  _prefix,
                  style: TextStyle(
                    color: _borderColor == Colors.transparent
                        ? AppTheme.primaryLight
                        : _borderColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),

            // ── Option text ──────────────────────────────────────────────
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: state == AnswerState.idle
                      ? AppTheme.textPrimary
                      : (state == AnswerState.correct
                          ? AppTheme.correct
                          : AppTheme.wrong),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            // ── Result icon (fade in) ────────────────────────────────────
            AnimatedOpacity(
              opacity: state != AnswerState.idle ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 350),
              child: _icon != null
                  ? Icon(_icon, color: _iconColor, size: 22)
                  : const SizedBox(width: 22),
            ),
          ],
        ),
      ),
    );
  }
}
