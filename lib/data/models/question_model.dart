// ---------------------------------------------------------------------------
// question_model.dart  (Data Model)
// ---------------------------------------------------------------------------
// The data layer's representation of a question.  Responsible for:
//  1. Holding raw map data (simulates what you'd get from JSON / a DB).
//  2. Converting that raw data into a domain [Question] entity via a
//     **Factory Pattern** — `QuestionFactory.fromMap()`.
//
// Factory Pattern benefit: centralises object-creation logic.  If the raw
// structure changes (e.g. the key "answer_index" becomes "correct"), only
// this factory method needs updating.
// ---------------------------------------------------------------------------

import 'package:quiz_app/domain/entities/question.dart';

/// Raw data transfer object — mirrors the shape of a JSON question record.
class QuestionModel {
  final String id;
  final String text;
  final List<String> options;
  final int correctIndex;
  final String category;

  const QuestionModel({
    required this.id,
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.category,
  });

  // ── Factory Pattern ───────────────────────────────────────────────────────
  /// Creates a [QuestionModel] from a raw Map (e.g. decoded JSON).
  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    return QuestionModel(
      id:           map['id'] as String,
      text:         map['text'] as String,
      options:      List<String>.from(map['options'] as List),
      correctIndex: map['correctIndex'] as int,
      category:     map['category'] as String? ?? 'General',
    );
  }

  /// Converts this data model into the pure domain [Question] entity.
  Question toEntity() {
    return Question(
      id:           id,
      text:         text,
      options:      options,
      correctIndex: correctIndex,
      category:     category,
    );
  }
}

// ── QuestionFactory ────────────────────────────────────────────────────────
/// Static factory used throughout the data layer to create [Question] entities
/// directly from raw maps — without needing to instantiate QuestionModel.
class QuestionFactory {
  QuestionFactory._(); // Prevent instantiation.

  /// Creates a domain [Question] entity from a raw data map.
  static Question fromMap(Map<String, dynamic> map) {
    return QuestionModel.fromMap(map).toEntity();
  }

  /// Creates a list of domain [Question] entities from a list of raw maps.
  static List<Question> fromMapList(List<Map<String, dynamic>> list) {
    return list.map(fromMap).toList();
  }
}
