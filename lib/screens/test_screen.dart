import 'dart:math';
import 'package:flutter/material.dart';
import 'package:programming_aptitude_quiz/main.dart';
import 'package:programming_aptitude_quiz/models/question_model.dart';
import 'package:programming_aptitude_quiz/screens/result_screen.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({Key? key}) : super(key: key);

  @override
  _TestScreenState createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  bool _isHintVisible = false;
  List<String> _shuffledOptions = [];
  QuestionModel _currentQuestion = quizBrain.getCurrentQuestion();

  @override
  void initState() {
    super.initState();
    _shuffleOptions();
  }

  void _shuffleOptions() {
    _shuffledOptions = List.from(_currentQuestion.options);
    _shuffledOptions.shuffle(Random());
  }

  List<TextSpan> _buildTextSpans(String text) {
    // \nを改行、**...**を太字として解析する
    final List<TextSpan> spans = [];
    final List<String> lines = text.split(r'\n'); // \nで分割

    for (int i = 0; i < lines.length; i++) {
      final String line = lines[i];
      final List<String> parts =
          line.split(RegExp(r'(\*\*[^\*]+\*\*)')); // **...**で分割

      for (final part in parts) {
        if (part.startsWith('**') && part.endsWith('**')) {
          // 太字部分
          spans.add(
            TextSpan(
              text: part.substring(2, part.length - 2), // **を削除
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          );
        } else {
          // 通常のテキスト部分
          spans.add(TextSpan(text: part));
        }
      }

      if (i < lines.length - 1) {
        // 改行を追加
        spans.add(const TextSpan(text: '\n'));
      }
    }

    return spans;
  }

  void _checkAnswerAndProceed(int selectedOptionIndex) {
    int correctIndexInOriginal = _currentQuestion.options
        .indexOf(_currentQuestion.options[_currentQuestion.correctOptionIndex]);
    int selectedIndexInOriginal =
        _currentQuestion.options.indexOf(_shuffledOptions[selectedOptionIndex]);

    quizBrain.checkAnswer(correctIndexInOriginal == selectedIndexInOriginal
        ? _currentQuestion.correctOptionIndex
        : -1);

    if (quizBrain.isFinished()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ResultScreen()),
      );
    } else {
      quizBrain.nextQuestion();
      setState(() {
        _currentQuestion = quizBrain.getCurrentQuestion();
        _isHintVisible = false;
        _shuffleOptions();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '問題 ${quizBrain.questionNumber + 1} / ${quizBrain.quizQuestions.length}',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text.rich(
                        // TextSpanウィジェットでテキストを構成
                        TextSpan(
                          style: TextStyle(fontSize: 18, color: Colors.black),
                          // \nや**を改行や太字に変換する処理
                          children: _buildTextSpans(_currentQuestion.question),
                        ),
                      ),
                      if (_isHintVisible) ...[
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.yellow[100],
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.yellow),
                          ),
                          child: Text(
                            'ヒント: ${_currentQuestion.hint}',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                      const SizedBox(height: 40),
                      ...List.generate(_shuffledOptions.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: Colors.blue[50],
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text.rich(
                              TextSpan(
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black),
                                children:
                                    _buildTextSpans(_shuffledOptions[index]),
                              ),
                              textAlign: TextAlign.left,
                            ),
                            onPressed: () => _checkAnswerAndProceed(index),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              if (!_isHintVisible)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'ヒントを見る',
                    style: TextStyle(fontSize: 16),
                  ),
                  onPressed: () {
                    setState(() {
                      _isHintVisible = true;
                    });
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
