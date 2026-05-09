// ---------------------------------------------------------------------------
// quiz_viewmodel.dart  (Presentation ViewModel — MVVM)
// ---------------------------------------------------------------------------
// The heart of the MVVM pattern:
//  • Holds ALL quiz state (current question, score, timer, etc.)
//  • Exposes read-only getters consumed by the View (screens/widgets)
//  • Calls `notifyListeners()` to push updates — this is the Observer Pattern
//    implemented via Flutter's ChangeNotifier + Provider package.
//
// The ViewModel knows nothing about Flutter widgets. It only knows about
// domain entities and the repository interface, keeping business logic
// completely testable without a widget tree.
// ---------------------------------------------------------------------------

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:quiz_app/core/constants/app_constants.dart';
import 'package:quiz_app/domain/entities/question.dart';
import 'package:quiz_app/domain/repositories/i_quiz_repository.dart';

// ── Quiz State Enum ────────────────────────────────────────────────────────
/// Represents the high-level phase of the quiz session.
enum QuizState {
  idle,       // Before the quiz starts (start screen)
  inProgress, // A question is being answered
  answered,   // User just selected an answer (briefly shows feedback)
  finished,   // All questions done (result screen)
}

class QuizViewModel extends ChangeNotifier {
  // ── Dependencies (injected) ───────────────────────────────────────────────
  final IQuizRepository _repository;

  QuizViewModel({required IQuizRepository repository})
      : _repository = repository;

  // ── Private State ─────────────────────────────────────────────────────────
  List<Question> _questions = [];
  int _currentIndex      = 0;
  int _score             = 0;
  int _timeLeft          = kQuestionTimeSeconds;
  int? _selectedIndex;          // null = not yet answered
  bool _isCorrect        = false;
  QuizState _quizState   = QuizState.idle;
  Timer? _questionTimer;

  // ── Public Getters (View reads these) ────────────────────────────────────
  QuizState get quizState        => _quizState;
  int       get currentIndex     => _currentIndex;
  int       get score            => _score;
  int       get timeLeft         => _timeLeft;
  int?      get selectedIndex    => _selectedIndex;
  bool      get isCorrect        => _isCorrect;
  int       get totalQuestions   => _questions.length;
  bool      get isLastQuestion   => _currentIndex >= _questions.length - 1;

  /// Progress as a fraction [0.0 – 1.0] for the progress bar widget.
  double get progress =>
      _questions.isEmpty ? 0 : (_currentIndex + 1) / _questions.length;

  /// Current percentage of timer elapsed (1.0 → 0.0) for the timer arc.
  double get timerFraction => _timeLeft / kQuestionTimeSeconds;

  /// Returns the current question, or null if the quiz hasn't started.
  Question? get currentQuestion =>
      _questions.isNotEmpty && _currentIndex < _questions.length
          ? _questions[_currentIndex]
          : null;

  /// Percentage score (0–100) used on the result screen.
  int get scorePercentage =>
      _questions.isEmpty ? 0 : ((_score / _questions.length) * 100).round();

  // ── Actions (View calls these) ────────────────────────────────────────────

  /// Loads questions and starts the first question's timer.
  void startQuiz() {
    // Fetch a fresh shuffled set from the repository (Singleton).
    _questions     = _repository.fetchRandomQuestions(count: kTotalQuestions);
    _currentIndex  = 0;
    _score         = 0;
    _quizState     = QuizState.inProgress;
    notifyListeners(); // Observer: screens rebuild
    _startTimer();
  }

  /// Called when the user taps an answer button.
  void selectAnswer(int index) {
    // Ignore taps if already answered or timer expired.
    if (_quizState != QuizState.inProgress || _selectedIndex != null) return;

    _questionTimer?.cancel();
    _selectedIndex = index;
    _isCorrect     = index == currentQuestion!.correctIndex;
    if (_isCorrect) _score++;

    _quizState = QuizState.answered;
    notifyListeners(); // Show feedback colours.

    // Auto-advance after a short delay so the user sees the result.
    Future.delayed(
      const Duration(milliseconds: kAnswerRevealDelayMs),
      _advance,
    );
  }

  /// Resets everything back to the idle state so the user can play again.
  void restartQuiz() {
    _questionTimer?.cancel();
    _questions     = [];
    _currentIndex  = 0;
    _score         = 0;
    _timeLeft      = kQuestionTimeSeconds;
    _selectedIndex = null;
    _quizState     = QuizState.idle;
    notifyListeners();
  }

  // ── Internal Helpers ──────────────────────────────────────────────────────

  /// Starts a 1-second periodic timer that counts down [_timeLeft].
  void _startTimer() {
    _timeLeft      = kQuestionTimeSeconds;
    _selectedIndex = null;
    _questionTimer?.cancel();

    _questionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        _timeLeft--;
        notifyListeners(); // Update timer widgets every second.
      } else {
        // Time's up — count as wrong and advance.
        timer.cancel();
        _selectedIndex = -1; // Sentinel: timed out, no selection.
        _quizState     = QuizState.answered;
        notifyListeners();
        Future.delayed(
          const Duration(milliseconds: kAnswerRevealDelayMs),
          _advance,
        );
      }
    });
  }

  /// Moves to the next question or ends the quiz.
  void _advance() {
    if (isLastQuestion) {
      _quizState = QuizState.finished;
      notifyListeners();
      return;
    }
    _currentIndex++;
    _quizState = QuizState.inProgress;
    notifyListeners();
    _startTimer();
  }

  @override
  void dispose() {
    _questionTimer?.cancel();
    super.dispose();
  }
}
