// ---------------------------------------------------------------------------
// quiz_repository.dart  (Data Repository — Singleton)
// ---------------------------------------------------------------------------
// Implements [IQuizRepository] and acts as the single source of truth for
// question data.
//
// **Singleton Pattern**: `QuizRepository.instance` guarantees only one
// repository object exists for the app's lifetime, preventing redundant data
// copies and providing a global, lazily-initialised accessor.
//
// In a real app you would replace `_rawQuestions` with an API call or
// a SQLite query — the ViewModel would not change at all.
// ---------------------------------------------------------------------------

import 'dart:math';
import 'package:quiz_app/data/models/question_model.dart';
import 'package:quiz_app/domain/entities/question.dart';
import 'package:quiz_app/domain/repositories/i_quiz_repository.dart';

class QuizRepository implements IQuizRepository {
  // ── Singleton ──────────────────────────────────────────────────────────────
  QuizRepository._internal();                         // Private constructor.
  static final QuizRepository _instance = QuizRepository._internal();
  static QuizRepository get instance => _instance;   // Public accessor.

  // ── Raw Question Bank ──────────────────────────────────────────────────────
  // 15 questions across different categories.
  // The Factory Pattern (QuestionFactory.fromMap) converts these maps into
  // typed domain entities at runtime.
  static const List<Map<String, dynamic>> _rawQuestions = [
    // ── Science ──
    {
      'id': 'q1',
      'category': 'Science',
      'text': 'What is the chemical symbol for Gold?',
      'options': ['Go', 'Gd', 'Au', 'Ag'],
      'correctIndex': 2,
    },
    {
      'id': 'q2',
      'category': 'Science',
      'text': 'Which planet is known as the Red Planet?',
      'options': ['Venus', 'Mars', 'Jupiter', 'Saturn'],
      'correctIndex': 1,
    },
    {
      'id': 'q3',
      'category': 'Science',
      'text': 'What is the speed of light in a vacuum (approx.)?',
      'options': [
        '300,000 km/s',
        '150,000 km/s',
        '450,000 km/s',
        '3,000 km/s',
      ],
      'correctIndex': 0,
    },
    {
      'id': 'q4',
      'category': 'Science',
      'text': 'What is the powerhouse of the cell?',
      'options': ['Nucleus', 'Ribosome', 'Mitochondria', 'Golgi apparatus'],
      'correctIndex': 2,
    },
    // ── Technology ──
    {
      'id': 'q5',
      'category': 'Technology',
      'text': 'Who co-founded Apple Inc. with Steve Jobs?',
      'options': ['Bill Gates', 'Steve Wozniak', 'Elon Musk', 'Larry Page'],
      'correctIndex': 1,
    },
    {
      'id': 'q6',
      'category': 'Technology',
      'text': 'What does "HTTP" stand for?',
      'options': [
        'HyperText Transfer Protocol',
        'High Tech Transfer Process',
        'Hyperlink Text Transform Protocol',
        'HyperText Transit Process',
      ],
      'correctIndex': 0,
    },
    {
      'id': 'q7',
      'category': 'Technology',
      'text': 'Which programming language was Flutter built with?',
      'options': ['Kotlin', 'Swift', 'Dart', 'TypeScript'],
      'correctIndex': 2,
    },
    // ── History ──
    {
      'id': 'q8',
      'category': 'History',
      'text': 'In which year did World War II end?',
      'options': ['1943', '1944', '1945', '1946'],
      'correctIndex': 2,
    },
    {
      'id': 'q9',
      'category': 'History',
      'text': 'Who was the first President of the United States?',
      'options': [
        'Abraham Lincoln',
        'Thomas Jefferson',
        'John Adams',
        'George Washington',
      ],
      'correctIndex': 3,
    },
    {
      'id': 'q10',
      'category': 'History',
      'text': 'The Great Wall of China was primarily built during which dynasty?',
      'options': ['Tang Dynasty', 'Ming Dynasty', 'Han Dynasty', 'Qin Dynasty'],
      'correctIndex': 1,
    },
    // ── Geography ──
    {
      'id': 'q11',
      'category': 'Geography',
      'text': 'What is the capital city of Australia?',
      'options': ['Sydney', 'Melbourne', 'Canberra', 'Brisbane'],
      'correctIndex': 2,
    },
    {
      'id': 'q12',
      'category': 'Geography',
      'text': 'Which is the longest river in the world?',
      'options': ['Amazon', 'Yangtze', 'Mississippi', 'Nile'],
      'correctIndex': 3,
    },
    // ── Mathematics ──
    {
      'id': 'q13',
      'category': 'Mathematics',
      'text': 'What is the value of π (Pi) rounded to 2 decimal places?',
      'options': ['3.12', '3.14', '3.16', '3.18'],
      'correctIndex': 1,
    },
    {
      'id': 'q14',
      'category': 'Mathematics',
      'text': 'What is the square root of 144?',
      'options': ['11', '12', '13', '14'],
      'correctIndex': 1,
    },
    // ── Pop Culture ──
    {
      'id': 'q15',
      'category': 'Pop Culture',
      'text': 'Which movie features the quote "May the Force be with you"?',
      'options': ['Star Trek', 'Star Wars', 'Interstellar', 'The Matrix'],
      'correctIndex': 1,
    },
  ];

  // ── IQuizRepository Implementation ────────────────────────────────────────
  @override
  List<Question> fetchQuestions() {
    // Use the Factory to convert all raw maps into domain entities.
    return QuestionFactory.fromMapList(
      _rawQuestions.map((m) => Map<String, dynamic>.from(m)).toList(),
    );
  }

  @override
  List<Question> fetchRandomQuestions({int count = 10}) {
    final all = fetchQuestions();
    all.shuffle(Random());
    return all.take(count).toList();
  }
}
