import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'quiz_end_page.dart';

class QuizContentPreferencePage extends StatelessWidget {

  final UserQuizAnswers quizAnswers;

  QuizContentPreferencePage({required this.quizAnswers});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recommendation quiz"),
        backgroundColor: const Color(0xFFDEECFB),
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
                const Text("Do you want to watch a movie or start a new series?",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 80),

                TextButton(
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
                    'Movie',
                    style: TextStyle(color: Colors.white), 
                  ),
                ),

                // ElevatedButton(
                //   onPressed: () {
                //     // Select both movies as the user answer
                //     quizAnswers.contentType.clear(); // Clear existing content types if any
                //     quizAnswers.contentType.add('movie');
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => QuizEndPage(quizAnswers: quizAnswers),
                //       ),
                //     );
                //   },
                //   child: Text("Movie"),
                // ),
            
                const SizedBox(height: 20),

                TextButton(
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
                    'TV series',
                    style: TextStyle(color: Colors.white), 
                  ),
                ),
            
                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    // Select both movies and TV series as the user answer
                    quizAnswers.contentType.clear(); // Clear existing content types if any
                    quizAnswers.contentType.add('either');
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizEndPage(quizAnswers: quizAnswers),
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
                    'Either is fine',
                    style: TextStyle(color: Colors.white), 
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}