// ---------------------------------------------------------------------------
// question.dart  (Domain Entity)
// ---------------------------------------------------------------------------
// A pure Dart class with no Flutter or data-layer dependencies.
// This is the canonical representation of a quiz question inside the app.
// The domain layer defines *what* a question is; data/presentation layers
// handle *how* it is stored or displayed.
// ---------------------------------------------------------------------------

class Question {
  /// Unique identifier — used for keying and equality checks.
  final String id;

  /// The question text shown to the user.
  final String text;

  /// Exactly 4 answer options.
  final List<String> options;

  /// Zero-based index into [options] that is the correct answer.
  final int correctIndex;

  /// Optional category label (e.g. "Science", "History").
  final String category;

  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctIndex,
    this.category = 'General',
  })  : assert(options.length == 4, 'Each question must have exactly 4 options'),
        assert(
          correctIndex >= 0 && correctIndex < 4,
          'correctIndex must be 0-3',
        );

  /// Convenience getter — returns the text of the correct option.
  String get correctAnswer => options[correctIndex];

  @override
  String toString() => 'Question(id: $id, text: $text)';
}
