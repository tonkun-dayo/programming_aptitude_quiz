// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionModel _$QuestionModelFromJson(Map<String, dynamic> json) =>
    QuestionModel(
      id: (json['id'] as num).toInt(),
      question: json['question'] as String,
      options: (json['options'] as List).map((e) => e.toString()).toList(),
      correctOptionIndex: (json['correct_option_index'] as num).toInt(),
      hint: json['hint'] as String,
      category: json['category'] as String,
    );

Map<String, dynamic> _$QuestionModelToJson(QuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'options': instance.options,
      'correct_option_index': instance.correctOptionIndex,
      'hint': instance.hint,
      'category': instance.category,
    };

QuizData _$QuizDataFromJson(Map<String, dynamic> json) => QuizData(
      resources: Map<String, String>.from(json['resources'] as Map),
      questions: (json['questions'] as List<dynamic>)
          .map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuizDataToJson(QuizData instance) => <String, dynamic>{
      'resources': instance.resources,
      'questions': instance.questions,
    };
