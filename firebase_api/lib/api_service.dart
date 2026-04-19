import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import './question.dart';

Future<List<QuestionData>> fetchQuestion() async{
   final response = await http.get(Uri.parse('https://opentdb.com/api.php?amount=10&category=9&difficulty=easy&type=multiple'));
   if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final questions = (data['results'] as List)
	 .map((item) => QuestionData.fromJson(item))
	 .toList();
      
      return questions;
   }else{
      throw Exception('${response.statusCode}');
   }
}
