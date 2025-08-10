import 'dart:math';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:programming_aptitude_quiz/models/question_model.dart';
import 'package:collection/collection.dart';
import 'package:yaml/yaml.dart';
import 'dart:developer' as dev;

class QuizBrain {
  List<QuestionModel> _allQuestions = [];
  List<QuestionModel> _quizQuestions = [];
  int _questionNumber = 0;
  int _score = 0;
  Map<String, int> _categoryScores = {'論理的思考': 0, '疑似プログラミング': 0, '概念理解': 0};
  Map<String, String> _learningResources = {};

  // getter
  List<QuestionModel> get quizQuestions => _quizQuestions;
  int get questionNumber => _questionNumber;
  int get score => _score;
  Map<String, int> get categoryScores => _categoryScores;
  Map<String, String> get learningResources => _learningResources;

  Future<void> loadQuestions() async {
    final String yamlString = await rootBundle.loadString('assets/data.yaml');
    final YamlMap yamlMap = loadYaml(yamlString);
    final String jsonString = json.encode(yamlMap);
    final QuizData data = QuizData.fromJson(json.decode(jsonString));
    _allQuestions = data.questions;
    _learningResources = data.resources;
  }

  void startNewQuiz() {
    _questionNumber = 0;
    _score = 0;
    _categoryScores = {'論理的思考': 0, '疑似プログラミング': 0, '概念理解': 0};
    _quizQuestions = _selectRandomQuestions();
    dev.log(
        'Quiz questions selected: ${_quizQuestions.map((q) => q.id).toList()}');
  }

  List<QuestionModel> _selectRandomQuestions() {
    List<QuestionModel> selectedQuestions = [];
    final random = Random();

    // 1. 各カテゴリから最低2問ずつ選択
    final Map<String, List<QuestionModel>> categorizedQuestions =
        groupBy(_allQuestions, (q) => q.category);

    categorizedQuestions.forEach((category, questions) {
      questions.shuffle(random);
      selectedQuestions.addAll(questions.sublist(0, 2));
    });

    // 2. 残り4問をランダムに追加
    final remainingQuestions =
        _allQuestions.where((q) => !selectedQuestions.contains(q)).toList();
    remainingQuestions.shuffle(random);
    selectedQuestions.addAll(remainingQuestions.sublist(0, 4));

    // 3. 最終的な出題順をシャッフル
    selectedQuestions.shuffle(random);
    return selectedQuestions;
  }

  QuestionModel getCurrentQuestion() {
    return _quizQuestions[_questionNumber];
  }

  void checkAnswer(int selectedIndex) {
    QuestionModel currentQuestion = _quizQuestions[_questionNumber];
    if (selectedIndex == currentQuestion.correctOptionIndex) {
      _score++;
      _categoryScores[currentQuestion.category] =
          (_categoryScores[currentQuestion.category] ?? 0) + 1;
    }
  }

  void nextQuestion() {
    if (_questionNumber < _quizQuestions.length - 1) {
      _questionNumber++;
    }
  }

  bool isFinished() {
    return _questionNumber >= _quizQuestions.length - 1;
  }

  String getLowestScoringCategory() {
    String? lowestCategory;
    int lowestScore = 100;
    _categoryScores.forEach((category, score) {
      if (score < lowestScore) {
        lowestScore = score;
        lowestCategory = category;
      }
    });
    return lowestCategory ?? '論理的思考';
  }

  String getResourceUrlForCategory(String category) {
    return _learningResources[category] ?? 'https://your-site.com';
  }
}
