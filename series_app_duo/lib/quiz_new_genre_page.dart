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
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("So you want to watch something new? Do you know what genre you want to try?",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 80),
                
                TextButton(
                  onPressed: () {
                    // Move to the next question
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizSpecificGenrePage(quizAnswers: quizAnswers),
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
                    'Yes, let me choose a specific one',
                    style: TextStyle(color: Colors.white), 
                  ),
                ),
                // ElevatedButton(
                //   onPressed: () {
                //     // Move to the next question
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => QuizSpecificGenrePage(quizAnswers: quizAnswers),
                //       ),
                //     );
                //   },
                //   child: Text("Yes, let me choose a specific one"),
                // ),
            
                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    // Move to the next question without setting the genres yet
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizKeywordPage(quizAnswers: quizAnswers),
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
                    "I don't know which genre",
                    style: TextStyle(color: Colors.white), 
                  ),
                ),
            
                // ElevatedButton(
                //   onPressed: () {
                //     // Move to the next question without setting the genres yet
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => QuizKeywordPage(quizAnswers: quizAnswers),
                //       ),
                //     );
                //   },
                //   child: Text("I don't know which genre"),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}