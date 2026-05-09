// ---------------------------------------------------------------------------
// main.dart — Entry Point
// ---------------------------------------------------------------------------
// Sets up the Provider tree (dependency injection + state management) and
// launches the app.
//
// Why MultiProvider at the root?
//   Using ChangeNotifierProvider with the ViewModel means the Provider
//   package manages the ViewModel's lifecycle (create + dispose) and exposes
//   it to the entire widget subtree via InheritedWidget — this IS the
//   Observer Pattern: widgets subscribe to state changes without tightly
//   coupling to the ViewModel's internals.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/core/theme/app_theme.dart';
import 'package:quiz_app/data/repositories/quiz_repository.dart';
import 'package:quiz_app/presentation/viewmodels/quiz_viewmodel.dart';
import 'package:quiz_app/presentation/screens/start_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait orientation for a focused quiz experience.
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Apply a dark status-bar style to complement the dark theme.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provide the ViewModel at the root so any screen can access it.
        // We inject the Singleton repository into the ViewModel here —
        // this is Constructor Injection (a form of Dependency Inversion).
        ChangeNotifierProvider<QuizViewModel>(
          create: (_) => QuizViewModel(
            repository: QuizRepository.instance, // Singleton
          ),
        ),
      ],
      child: MaterialApp(
        title: 'QuizMaster',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const StartScreen(),

        // Named routes for optional deep-linking / testing convenience.
        routes: {
          '/start': (_) => const StartScreen(),
        },
      ),
    );
  }
}
