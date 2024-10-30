import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'wheel.dart';

class QuizEndPage extends StatelessWidget {

  final UserQuizAnswers quizAnswers;

  QuizEndPage({required this.quizAnswers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recommendation quiz")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Okay, I am ready to help you decide! I have prepared some suggestions for you and I will leave the rest to luck."),
          ElevatedButton(
            onPressed: () {
              print("Sending quiz results to wheel page: genres: ${quizAnswers.genres}, content type: ${quizAnswers.contentType}");
              // Move to the wheel page
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyWheel(quizAnswers: quizAnswers),
                ),
              );
            },
            child: Text("Let's go"),
          ),
        ],
      ),
    );
  }
}