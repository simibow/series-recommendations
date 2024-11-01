import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'quiz_specific_genre_page.dart';
import 'quiz_keywords_page.dart';

class QuizNewGenrePage extends StatelessWidget {

  final UserQuizAnswers quizAnswers;

  QuizNewGenrePage({required this.quizAnswers});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, 
      appBar: AppBar(backgroundColor: const Color(0xFFDEECFB), title: const Text("Recommendation quiz"),
      ),
      body: Container(
        // background color
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFDEECFB), Color(0xFFF1F2B5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        // page content
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("So you want to watch something new? Do you know what genre you want to try?"),
            ElevatedButton(
              onPressed: () {
                // Move to the next question
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizSpecificGenrePage(quizAnswers: quizAnswers),
                  ),
                );
              },
              child: Text("Yes, let me choose a specific one"),
            ),
        
            const SizedBox(height: 20),
        
            ElevatedButton(
              onPressed: () {
                // Move to the next question without setting the genres yet
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizKeywordPage(quizAnswers: quizAnswers),
                  ),
                );
              },
              child: Text("I don't know which genre"),
            ),
          ],
        ),
      ),
    );
  }
}