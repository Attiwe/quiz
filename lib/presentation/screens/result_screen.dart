// ---------------------------------------------------------------------------
// result_screen.dart
// ---------------------------------------------------------------------------
// Displays the final score with:
//   • An animated score circle (counts up from 0 to the final score).
//   • A grade badge (S / A / B / C / F) based on percentage.
//   • A motivational message.
//   • Play Again and Go Home buttons.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/core/theme/app_theme.dart';
import 'package:quiz_app/presentation/viewmodels/quiz_viewmodel.dart';
import 'package:quiz_app/presentation/screens/start_screen.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _scaleAnim = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _fadeAnim  = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  // ── Grade logic ────────────────────────────────────────────────────────────
  ({String letter, Color color, String message}) _grade(int pct) {
    if (pct >= 90) {
      return (
        letter: 'S',
        color: AppTheme.accent,
        message: '🏆 Outstanding! You\'re a quiz master!'
      );
    }
    if (pct >= 75) {
      return (
        letter: 'A',
        color: AppTheme.correct,
        message: '🎉 Excellent work! Almost perfect!'
      );
    }
    if (pct >= 60) {
      return (
        letter: 'B',
        color: AppTheme.primaryLight,
        message: '👍 Good job! Keep it up!'
      );
    }
    if (pct >= 40) {
      return (letter: 'C', color: AppTheme.timerLow, message: '📚 Not bad! A bit more study needed.');
    }
    return (letter: 'F', color: AppTheme.wrong, message: '💪 Don\'t give up! Try again!');
  }

  void _restart(BuildContext context) {
    context.read<QuizViewModel>().restartQuiz();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const StartScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm    = context.read<QuizViewModel>();
    final pct   = vm.scorePercentage;
    final grade = _grade(pct);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnim,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── Header ──────────────────────────────────────────────
                  const Text(
                    'Quiz Complete!',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    grade.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 15),
                  ),
                  const SizedBox(height: 40),

                  // ── Score circle ─────────────────────────────────────────
                  ScaleTransition(
                    scale: _scaleAnim,
                    child: _ScoreCircle(
                      score:  vm.score,
                      total:  vm.totalQuestions,
                      pct:    pct,
                      grade:  grade.letter,
                      color:  grade.color,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ── Stats breakdown ──────────────────────────────────────
                  _BreakdownRow(
                    correct:  vm.score,
                    wrong:    vm.totalQuestions - vm.score,
                    total:    vm.totalQuestions,
                  ),
                  const SizedBox(height: 44),

                  // ── Play again button ─────────────────────────────────────
                  _ActionButton(
                    label:  'Play Again',
                    icon:   Icons.replay_rounded,
                    gradient: AppTheme.primaryGradient,
                    onTap:  () => _restart(context),
                  ),
                  const SizedBox(height: 14),

                  // ── Home button ───────────────────────────────────────────
                  OutlinedButton.icon(
                    onPressed: () => _restart(context),
                    icon: const Icon(Icons.home_rounded),
                    label: const Text('Back to Home'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.primaryLight,
                      side: const BorderSide(color: AppTheme.primary),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 36, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      textStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Score Circle ─────────────────────────────────────────────────────────────
class _ScoreCircle extends StatelessWidget {
  final int score;
  final int total;
  final int pct;
  final String grade;
  final Color color;

  const _ScoreCircle({
    required this.score,
    required this.total,
    required this.pct,
    required this.grade,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withOpacity(0.15), Colors.transparent],
        ),
        border: Border.all(color: color.withOpacity(0.6), width: 3),
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.35), blurRadius: 30, spreadRadius: 6),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Grade letter
          Text(
            grade,
            style: TextStyle(
              color: color,
              fontSize: 48,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          const SizedBox(height: 6),
          // Fraction
          Text(
            '$score / $total',
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            '$pct%',
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Breakdown Row ─────────────────────────────────────────────────────────────
class _BreakdownRow extends StatelessWidget {
  final int correct;
  final int wrong;
  final int total;

  const _BreakdownRow({
    required this.correct,
    required this.wrong,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _Stat(icon: Icons.check_circle_rounded, label: 'Correct',
              value: '$correct', color: AppTheme.correct),
          _Divider(),
          _Stat(icon: Icons.cancel_rounded, label: 'Wrong',
              value: '$wrong', color: AppTheme.wrong),
          _Divider(),
          _Stat(icon: Icons.quiz_rounded, label: 'Total',
              value: '$total', color: AppTheme.primaryLight),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 40, color: AppTheme.surfaceLight);
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _Stat({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 6),
        Text(value,
            style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w800)),
        Text(label,
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
      ],
    );
  }
}

// ── Action Button ─────────────────────────────────────────────────────────────
class _ActionButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 17),
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary.withOpacity(0.4),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
