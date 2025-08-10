import 'package:json_annotation/json_annotation.dart';
part 'question_model.g.dart';

@JsonSerializable()
class QuestionModel {
  int id;
  String question;
  List<String> options;
  @JsonKey(name: 'correct_option_index')
  int correctOptionIndex;
  String hint;
  String category;

  QuestionModel({
    required this.id,
    required this.question,
    required this.options,
    required this.correctOptionIndex,
    required this.hint,
    required this.category,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);
}

@JsonSerializable()
class QuizData {
  Map<String, String> resources;
  List<QuestionModel> questions;

  QuizData({required this.resources, required this.questions});

  factory QuizData.fromJson(Map<String, dynamic> json) =>
      _$QuizDataFromJson(json);
  Map<String, dynamic> toJson() => _$QuizDataToJson(this);
}
