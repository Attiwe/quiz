// ---------------------------------------------------------------------------
// app_constants.dart
// ---------------------------------------------------------------------------
// Centralised constants used throughout the app.
// Keeping them in one place makes refactoring easy and avoids magic numbers.
// ---------------------------------------------------------------------------

/// Total time (in seconds) allowed for answering each question.
const int kQuestionTimeSeconds = 15;

/// Short delay (ms) after an answer is selected before advancing to the next
/// question — gives the user time to see the feedback colour.
const int kAnswerRevealDelayMs = 1000;

/// Number of questions per quiz session.
const int kTotalQuestions = 15;
