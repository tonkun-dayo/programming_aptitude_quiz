import 'package:flutter/material.dart';
import 'package:programming_aptitude_quiz/screens/start_screen.dart';
import 'package:programming_aptitude_quiz/services/quiz_brain.dart';

QuizBrain quizBrain = QuizBrain();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await quizBrain.loadQuestions();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'プログラミング素養診断',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: StartScreen(),
    );
  }
}
