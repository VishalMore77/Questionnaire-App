class QuestionModel {
  final String id;
  final String questionText;
  final List<String> options;

  QuestionModel({
    required this.id,
    required this.questionText,
    required this.options,
  });

  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    return QuestionModel(
      id: map['id'],
      questionText: map['questionText'],
      options: List<String>.from(map['options']),
    );
  }
}
