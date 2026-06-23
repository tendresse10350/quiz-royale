import 'dart:math';
import 'package:quiz_royale/data/questions_data.dart';

class Question {
  final String id;
  final String type;
  final String category;
  final String difficulty;
  final String questionText;
  final String correctAnswer;
  final List<String> wrongAnswers;
  final int points;
  final int timeLimit;
  final String? imageUrl;
  final String? soundUrl;
  String? explanation;
  List<String>? _shuffledAnswers;

  Question({
    required this.id,
    required this.type,
    required this.category,
    required this.difficulty,
    required this.questionText,
    required this.correctAnswer,
    required this.wrongAnswers,
    this.points = 10,
    this.timeLimit = 10,
    this.imageUrl,
    this.soundUrl,
    this.explanation,
  }) {
    _shuffleOnce();
  }

  void _shuffleOnce() {
    final answers = [correctAnswer, ...wrongAnswers];
    answers.shuffle(Random());
    _shuffledAnswers = answers;
  }

  List<String> get allAnswers => _shuffledAnswers ?? [correctAnswer, ...wrongAnswers];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'category': category,
      'difficulty': difficulty,
      'question': questionText,
      'correct_answer': correctAnswer,
      'wrong_1': wrongAnswers.isNotEmpty ? wrongAnswers[0] : '',
      'wrong_2': wrongAnswers.length > 1 ? wrongAnswers[1] : '',
      'wrong_3': wrongAnswers.length > 2 ? wrongAnswers[2] : '',
      'points': points,
      'time_limit': timeLimit,
      'image_url': imageUrl,
      'sound_url': soundUrl,
      'explanation': explanation,
    };
  }

  static List<Question> getSampleQuestions() => QuestionsData.getAll();

  static List<Question> getRandomForGame(int count, String category, String difficulty) {
    final exact = QuestionsData.getByCategoryAndDifficulty(category, difficulty);
    final result = List<Question>.from(exact)..shuffle(Random());
    if (result.length >= count) return result.take(count).toList();
    final rest = QuestionsData.getByCategory(category)
        .where((q) => q.difficulty != difficulty)
        .toList()
      ..shuffle(Random());
    result.addAll(rest);
    if (result.length >= count) return result.take(count).toList();
    final all = QuestionsData.getAll()
        .where((q) => q.category != category)
        .toList()
      ..shuffle(Random());
    result.addAll(all);
    return result.take(count).toList();
  }

  static List<String> getAllCategories() => QuestionsData.getAllCategories();
}
