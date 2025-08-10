import 'package:flutter/material.dart';
import 'package:programming_aptitude_quiz/services/quiz_brain.dart';
import 'package:programming_aptitude_quiz/screens/test_screen.dart';
import 'package:programming_aptitude_quiz/main.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'プログラミング素養適性診断',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'このアプリは、あなたがプログラミングを始める上で大切な「論理的思考力」や「問題解決能力」といった素養が、どのくらい備わっているかを診断するためのものです。',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              const SizedBox(height: 20),
              Text(
                '【このアプリでできること】\n'
                '・10問のテストを通じて、あなたの潜在的なプログラミング適性を診断します。\n'
                '・診断結果から、あなたの強みと課題を明確にします。\n'
                '・課題克服のための学習リソースを提示し、次のステップへと導きます。',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              const SizedBox(height: 20),
              Text(
                'このテストは、プログラミングの経験が全くない方でも大丈夫です。\n'
                '大切なのは、知識ではなく「考え方」です。',
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue[600],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'テストを始める',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                onPressed: () {
                  quizBrain.startNewQuiz();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TestScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
