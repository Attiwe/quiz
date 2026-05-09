// ---------------------------------------------------------------------------
// quiz_screen.dart
// ---------------------------------------------------------------------------
// Main game screen. Observes [QuizViewModel] via Consumer<QuizViewModel> and
// rebuilds whenever the ViewModel notifies (Observer Pattern in action).
//
// Layout:
//   AppBar (progress bar + timer)  →  Question card  →  4 Answer buttons
//
// When quizState becomes [finished] this screen replaces itself with the
// ResultScreen via Navigator.pushReplacement so Back returns to Start.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/core/theme/app_theme.dart';
import 'package:quiz_app/presentation/viewmodels/quiz_viewmodel.dart';
import 'package:quiz_app/presentation/screens/result_screen.dart';
import 'package:quiz_app/presentation/widgets/answer_button.dart';
import 'package:quiz_app/presentation/widgets/progress_bar.dart';
import 'package:quiz_app/presentation/widgets/question_card.dart';
import 'package:quiz_app/presentation/widgets/timer_widget.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<QuizViewModel>(
      builder: (context, vm, _) {
        // ── Navigate to result when quiz finishes ──────────────────────────
        if (vm.quizState == QuizState.finished) {
          // Use addPostFrameCallback to avoid setState during build.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Navigator.of(context).pushReplacement(
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const ResultScreen(),
                  transitionsBuilder: (_, anim, __, child) =>
                      FadeTransition(opacity: anim, child: child),
                  transitionDuration: const Duration(milliseconds: 600),
                ),
              );
            }
          });
        }

        final question = vm.currentQuestion;
        if (question == null) return const SizedBox.shrink();

        return Scaffold(
          backgroundColor: AppTheme.background,
          body: Container(
            decoration:
                const BoxDecoration(gradient: AppTheme.backgroundGradient),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ── Top bar: progress + timer ────────────────────────
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: QuizProgressBar(
                            current: vm.currentIndex + 1,
                            total:   vm.totalQuestions,
                            value:   vm.progress,
                          ),
                        ),
                        const SizedBox(width: 16),
                        TimerWidget(
                          secondsLeft: vm.timeLeft,
                          fraction:    vm.timerFraction,
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // ── Question card ────────────────────────────────────
                    QuestionCard(question: question),
                    const SizedBox(height: 28),

                    // ── Answer buttons ───────────────────────────────────
                    Expanded(
                      child: ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: question.options.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          // Determine visual state of each button
                          final state = _resolveState(vm, i);
                          return AnswerButton(
                            text:    question.options[i],
                            index:   i,
                            state:   state,
                            onTap:   () => vm.selectAnswer(i),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ── Subtle skip row (optional) ────────────────────────
                    if (vm.quizState == QuizState.inProgress)
                      Center(
                        child: TextButton(
                          onPressed: () => vm.selectAnswer(-1),
                          child: const Text(
                            'Skip question →',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ── Helper: maps ViewModel state to button AnswerState ─────────────────────
  AnswerState _resolveState(QuizViewModel vm, int index) {
    if (vm.selectedIndex == null) return AnswerState.idle;

    final correctIndex = vm.currentQuestion!.correctIndex;

    // Always highlight the correct answer after selection
    if (index == correctIndex) return AnswerState.correct;

    // The chosen wrong answer
    if (index == vm.selectedIndex) return AnswerState.wrong;

    return AnswerState.idle;
  }
}
