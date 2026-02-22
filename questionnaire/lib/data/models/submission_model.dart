class SubmissionModel {
  final int? id;
  final String questionnaireId;
  final String submissionDateTime;
  final double latitude;
  final double longitude;
  final Map<String, String> answers;

  SubmissionModel({
    this.id,
    required this.questionnaireId,
    required this.submissionDateTime,
    required this.latitude,
    required this.longitude,
    required this.answers,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'questionnaireId': questionnaireId,
      'submissionDateTime': submissionDateTime,
      'latitude': latitude,
      'longitude': longitude,
      'answers': answers.entries.map((e) => '${e.key}:${e.value}').join('|'),
    };
  }

  factory SubmissionModel.fromMap(Map<String, dynamic> map) {
    final answersStr = map['answers'] as String;
    final answersMap = <String, String>{};
    if (answersStr.isNotEmpty) {
      for (var pair in answersStr.split('|')) {
        final parts = pair.split(':');
        if (parts.length == 2) {
          answersMap[parts[0]] = parts[1];
        }
      }
    }
    return SubmissionModel(
      id: map['id'],
      questionnaireId: map['questionnaireId'],
      submissionDateTime: map['submissionDateTime'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      answers: answersMap,
    );
  }
}
