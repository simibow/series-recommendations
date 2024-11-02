import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'wheel.dart';

class QuizEndPage extends StatelessWidget {

  final UserQuizAnswers quizAnswers;

  QuizEndPage({required this.quizAnswers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, 
      appBar: AppBar(
        backgroundColor: const Color(0xFFDEECFB), 
        title: const Text("Recommendation quiz"),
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
            const Text("Okay, I am ready to help you decide! I have prepared some suggestions for you and I will leave the rest to luck.",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 80),

            TextButton(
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
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(const Color(0xff3B4AEE)),
                padding: WidgetStateProperty.all<EdgeInsets>(
                  EdgeInsets.symmetric(vertical: 16, horizontal: 32), 
                ),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8), 
                  ),
                ),
              ),
              child: const Text(
                "Let's go",
                style: TextStyle(color: Colors.white), 
              ),
            ),
            // ElevatedButton(
            //   onPressed: () {
            //     print("Sending quiz results to wheel page: genres: ${quizAnswers.genres}, content type: ${quizAnswers.contentType}");
            //     // Move to the wheel page
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(
            //         builder: (context) => MyWheel(quizAnswers: quizAnswers),
            //       ),
            //     );
            //   },
            //   child: Text("Let's go"),
            // ),
          ],
        ),
      ),
    );
  }
}