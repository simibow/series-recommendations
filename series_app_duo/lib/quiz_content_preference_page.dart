import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'quiz_end_page.dart';

class QuizContentPreferencePage extends StatelessWidget {

  final UserQuizAnswers quizAnswers;

  QuizContentPreferencePage({required this.quizAnswers});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recommendation quiz")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Do you want to watch a movie or start a new series?"),
          ElevatedButton(
            onPressed: () {
              // Select both movies as the user answer
              quizAnswers.contentType.clear(); // Clear existing content types if any
              quizAnswers.contentType.add('movie');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizEndPage(quizAnswers: quizAnswers),
                ),
              );
            },
            child: Text("Movie"),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              // Select TV series as the user answer
              quizAnswers.contentType.clear(); // Clear existing content types if any
              quizAnswers.contentType.add('tv_series');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizEndPage(quizAnswers: quizAnswers),
                ),
              );
            },
            child: Text("TV series"),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              // Select both movies and TV series as the user answer
              quizAnswers.contentType.clear(); // Clear existing content types if any
              quizAnswers.contentType.add('movie');
              quizAnswers.contentType.add('tv_series');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizEndPage(quizAnswers: quizAnswers),
                ),
              );
            },
            child: Text("Either is fine"),
          ),
        ],
      ),
    );
  }
}