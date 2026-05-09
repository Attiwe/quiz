# QuizMaster — Flutter Quiz App

A production-ready Flutter Quiz App built with **MVVM + Clean Architecture**, **Provider** state management, and premium dark UI.

---

## 🚀 Quick Start

```bash
cd quiz_app
flutter pub get
flutter run
```

---

## 🗂 Project Structure

```
quiz_app/
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart      # Timer duration, delays, question count
│   │   └── theme/
│   │       └── app_theme.dart          # Dark theme, colours, typography
│   │
│   ├── data/                           # Data Layer
│   │   ├── models/
│   │   │   └── question_model.dart     # QuestionModel + QuestionFactory
│   │   └── repositories/
│   │       └── quiz_repository.dart    # Singleton with 15 questions
│   │
│   ├── domain/                         # Domain Layer (pure Dart)
│   │   ├── entities/
│   │   │   └── question.dart           # Question entity
│   │   └── repositories/
│   │       └── i_quiz_repository.dart  # Abstract interface
│   │
│   ├── presentation/                   # Presentation Layer (MVVM)
│   │   ├── viewmodels/
│   │   │   └── quiz_viewmodel.dart     # State machine + timer + scoring
│   │   ├── screens/
│   │   │   ├── start_screen.dart       # Landing / home
│   │   │   ├── quiz_screen.dart        # Active quiz
│   │   │   └── result_screen.dart      # Score + grade
│   │   └── widgets/
│   │       ├── answer_button.dart      # Animated option button
│   │       ├── progress_bar.dart       # Question progress indicator
│   │       ├── question_card.dart      # Glassmorphism question card
│   │       └── timer_widget.dart       # Circular countdown arc
│   │
│   └── main.dart                       # Provider setup + MaterialApp
│
├── test/
│   └── quiz_viewmodel_test.dart        # Unit tests
│
└── pubspec.yaml                        # Dependencies
```

---

## 🏛 Architecture & Design Patterns

### Clean Architecture (3 Layers)

| Layer | Responsibility |
|---|---|
| **Domain** | Pure Dart entities + abstract interfaces — no Flutter dependencies |
| **Data** | Implements interfaces, holds raw data, uses Factory to create entities |
| **Presentation** | MVVM — ViewModel holds state, screens observe via Provider |

### Design Patterns

| Pattern | Implementation |
|---|---|
| **Singleton** | `QuizRepository.instance` — one source of truth for all question data |
| **Factory** | `QuestionFactory.fromMap()` — centralises question object creation from raw maps |
| **Observer** | `QuizViewModel extends ChangeNotifier` + `Consumer<QuizViewModel>` — screens auto-rebuild on state change |
| **Repository** | `IQuizRepository` abstract interface — data layer is swappable (local ↔ API) |
| **State Machine** | `QuizState` enum (idle → inProgress → answered → finished) |

---

## ✨ Features

- ✅ 15 multiple-choice questions across 5 categories
- ✅ 4 answer options per question
- ✅ 15-second countdown timer per question (CustomPainter arc)
- ✅ Animated progress indicator
- ✅ Answer feedback (green = correct, red = wrong) with 1s reveal delay
- ✅ Auto-advance on timer expire (counts as wrong)
- ✅ Skip question button
- ✅ Score screen with S/A/B/C/F grade + motivational message
- ✅ Restart quiz functionality
- ✅ Premium dark UI with glassmorphism, gradients, micro-animations
- ✅ Portrait locked for focused UX
- ✅ Unit tests for ViewModel

---

## 🎨 Design System

- **Primary**: `#6C63FF` (violet)
- **Accent**: `#00D4AA` (teal)
- **Background**: `#0F0F1A` (deep navy)
- **Typography**: Poppins (Google Fonts)
- **Correct**: `#00C896` · **Wrong**: `#FF4A6E`

---

## 🧪 Running Tests

```bash
flutter test
```

---

## 📦 Dependencies

```yaml
provider: ^6.1.2       # State management (Observer pattern)
google_fonts: ^6.2.1   # Poppins typography
```
