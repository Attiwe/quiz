// ---------------------------------------------------------------------------
// i_quiz_repository.dart  (Domain Repository Interface)
// ---------------------------------------------------------------------------
// Defines the contract (abstract interface) that the data layer must fulfil.
// By programming to this interface the ViewModel never depends on a concrete
// data implementation; swapping to a remote API later requires no ViewModel
// changes — only a new class implementing this interface.
// ---------------------------------------------------------------------------

import 'package:quiz_app/domain/entities/question.dart';

/// Abstract repository consumed by [QuizViewModel].
abstract class IQuizRepository {
  /// Returns the full list of available questions.
  List<Question> fetchQuestions();

  /// Returns a shuffled subset of [count] questions.
  List<Question> fetchRandomQuestions({int count = 10});
}
