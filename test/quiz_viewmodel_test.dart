// ---------------------------------------------------------------------------
// quiz_viewmodel_test.dart
// ---------------------------------------------------------------------------
// Unit tests for the QuizViewModel — verifying state transitions, scoring,
// and timer behaviour without any widget infrastructure.
// Run with:  flutter test
// ---------------------------------------------------------------------------

import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/data/repositories/quiz_repository.dart';
import 'package:quiz_app/presentation/viewmodels/quiz_viewmodel.dart';

void main() {
  group('QuizViewModel', () {
    late QuizViewModel vm;

    setUp(() {
      // Inject the Singleton repository — no mocking needed since it's local.
      vm = QuizViewModel(repository: QuizRepository.instance);
    });

    tearDown(() => vm.dispose());

    test('initial state is idle', () {
      expect(vm.quizState, QuizState.idle);
      expect(vm.score, 0);
      expect(vm.currentIndex, 0);
    });

    test('startQuiz sets state to inProgress and loads questions', () {
      vm.startQuiz();
      expect(vm.quizState, QuizState.inProgress);
      expect(vm.totalQuestions, greaterThan(0));
      expect(vm.currentQuestion, isNotNull);
    });

    test('selecting incorrect answer increments no score', () {
      vm.startQuiz();
      final question = vm.currentQuestion!;
      // Find a wrong index.
      final wrongIndex = question.correctIndex == 0 ? 1 : 0;
      vm.selectAnswer(wrongIndex);
      expect(vm.score, 0);
      expect(vm.isCorrect, false);
    });

    test('selecting correct answer increments score', () {
      vm.startQuiz();
      final correctIndex = vm.currentQuestion!.correctIndex;
      vm.selectAnswer(correctIndex);
      expect(vm.score, 1);
      expect(vm.isCorrect, true);
    });

    test('restartQuiz resets all state to idle', () {
      vm.startQuiz();
      vm.selectAnswer(0);
      vm.restartQuiz();
      expect(vm.quizState, QuizState.idle);
      expect(vm.score, 0);
      expect(vm.currentIndex, 0);
      expect(vm.selectedIndex, isNull);
    });

    test('progress is 0 before quiz starts', () {
      expect(vm.progress, 0.0);
    });

    test('progress is correct fraction into quiz', () {
      vm.startQuiz();
      expect(vm.progress, closeTo(1 / vm.totalQuestions, 0.001));
    });
  });
}
