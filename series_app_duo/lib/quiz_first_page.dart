import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'quiz_new_genre_page.dart';
import 'quiz_content_preference_page.dart';

class QuizFirstPage extends StatelessWidget {

  final UserQuizAnswers quizAnswers;

  QuizFirstPage({required this.quizAnswers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recommendation quiz")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Hi, [name]! Do you want to watch one of your favorite genres or try something new?"),
          ElevatedButton(
            onPressed: () async {
              await quizAnswers.userChoosesFavoriteGenres();
              // Move to the next question
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizContentPreferencePage(quizAnswers: quizAnswers),
                ),
              );
            },
            child: Text("Favorite Genres"),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              // Move to the next question without setting the genres yet
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizNewGenrePage(quizAnswers: quizAnswers),
                ),
              );
            },
            child: Text("Try a New Genre"),
          ),
        ],
      ),
    );
  }
}