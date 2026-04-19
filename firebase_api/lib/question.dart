import 'dart:convert';
class QuestionData {
   final String question;
   final String correct_answer;
   final List<String> answers;

   QuestionData({
      required this.question,
      required this.correct_answer,
      required this.answers,
   });

   factory QuestionData.fromJson(Map<String, dynamic> json){

      List<String> answers = List<String>.from(json['incorrect_answers']);
      answers.add(json['correct_answer']);
      answers.shuffle();
     
      return QuestionData(
	 question: json['question'],
	 correct_answer: json['correct_answer'],
	 answers: answers,
      );
   }
}
