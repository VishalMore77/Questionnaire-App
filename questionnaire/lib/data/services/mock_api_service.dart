import 'package:questionnaire/data/models/questionnaire_model.dart';

class MockApiService {
  static Future<List<QuestionnaireModel>> getQuestionnaires() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    return [
      QuestionnaireModel.fromMap({
        'id': 'q1',
        'title': 'Customer Satisfaction Survey',
        'description': 'Help us improve our services',
        'questions': [
          {
            'id': 'q1_1',
            'questionText': 'How satisfied are you with our service?',
            'options': ['Very Satisfied', 'Satisfied', 'Neutral', 'Dissatisfied']
          },
          {
            'id': 'q1_2',
            'questionText': 'Would you recommend us to others?',
            'options': ['Definitely', 'Probably', 'Not Sure', 'No']
          },
          {
            'id': 'q1_3',
            'questionText': 'How easy was it to use our platform?',
            'options': ['Very Easy', 'Easy', 'Moderate', 'Difficult']
          },
          {
            'id': 'q1_4',
            'questionText': 'How responsive was our support team?',
            'options': ['Excellent', 'Good', 'Average', 'Poor']
          },
          {
            'id': 'q1_5',
            'questionText': 'How likely are you to use our service again?',
            'options': ['Very Likely', 'Likely', 'Unlikely', 'Very Unlikely']
          },
        ]
      }),
      QuestionnaireModel.fromMap({
        'id': 'q2',
        'title': 'Product Feedback',
        'description': 'Share your experience with our product',
        'questions': [
          {
            'id': 'q2_1',
            'questionText': 'How would you rate the product quality?',
            'options': ['Excellent', 'Good', 'Fair', 'Poor']
          },
          {
            'id': 'q2_2',
            'questionText': 'Does the product meet your expectations?',
            'options': ['Exceeds', 'Meets', 'Partially', 'Does Not Meet']
          },
          {
            'id': 'q2_3',
            'questionText': 'How is the value for money?',
            'options': ['Excellent', 'Good', 'Average', 'Poor']
          },
          {
            'id': 'q2_4',
            'questionText': 'Would you purchase again?',
            'options': ['Definitely', 'Probably', 'Maybe', 'No']
          },
          {
            'id': 'q2_5',
            'questionText': 'How satisfied are you overall?',
            'options': ['Very Satisfied', 'Satisfied', 'Neutral', 'Dissatisfied']
          },
        ]
      }),
      QuestionnaireModel.fromMap({
        'id': 'q3',
        'title': 'Employee Engagement Survey',
        'description': 'Your feedback matters to us',
        'questions': [
          {
            'id': 'q3_1',
            'questionText': 'How satisfied are you with your work environment?',
            'options': ['Very Satisfied', 'Satisfied', 'Neutral', 'Dissatisfied']
          },
          {
            'id': 'q3_2',
            'questionText': 'Do you feel valued at work?',
            'options': ['Always', 'Often', 'Sometimes', 'Rarely']
          },
          {
            'id': 'q3_3',
            'questionText': 'How clear are your job responsibilities?',
            'options': ['Very Clear', 'Clear', 'Somewhat Clear', 'Unclear']
          },
          {
            'id': 'q3_4',
            'questionText': 'How would you rate work-life balance?',
            'options': ['Excellent', 'Good', 'Fair', 'Poor']
          },
          {
            'id': 'q3_5',
            'questionText': 'Would you recommend this workplace?',
            'options': ['Definitely', 'Probably', 'Not Sure', 'No']
          },
        ]
      }),
    ];
  }
}
