import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_quiz_answers_model.dart';
import 'quiz_new_genre_page.dart';
import 'quiz_content_preference_page.dart';

class QuizFirstPage extends StatefulWidget {

  final UserQuizAnswers quizAnswers;

  QuizFirstPage({required this.quizAnswers});

  @override
  State<QuizFirstPage> createState() => _QuizFirstPageState();
}

class _QuizFirstPageState extends State<QuizFirstPage> {
  late String displayedName = "";

  Future<void> getUserDisplayedName() async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (userDoc.exists && userDoc.data() != null) {
      setState(() {
        displayedName = userDoc['displayName'];
      });
    }
  }
  @override
  void initState() {
    super.initState();
    getUserDisplayedName();
  }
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
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Hi, $displayedName! Do you want to watch one of your favorite genres or try something new?", 
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 80),

                TextButton(
                  onPressed: () async {
                    await widget.quizAnswers.userChoosesFavoriteGenres(); // select the user's favorite genres
                    // Move to the next question
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizContentPreferencePage(quizAnswers: widget.quizAnswers),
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
                    'Favorite Genres',
                    style: TextStyle(color: Colors.white), 
                  ),
                ),
                // ElevatedButton(
                //   onPressed: () async {
                //     await widget.quizAnswers.userChoosesFavoriteGenres();
                //     // Move to the next question
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => QuizContentPreferencePage(quizAnswers: widget.quizAnswers),
                //       ),
                //     );
                //   },
                //   child: Text("Favorite Genres"),
                // ),
            
                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    // Move to the next question without setting the genres yet
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizNewGenrePage(quizAnswers: widget.quizAnswers),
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
                    'Try a New Genre',
                    style: TextStyle(color: Colors.white), 
                  ),
                ),
            
                // ElevatedButton(
                //   onPressed: () {
                //     // Move to the next question without setting the genres yet
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => QuizNewGenrePage(quizAnswers: widget.quizAnswers),
                //       ),
                //     );
                //   },
                //   child: Text("Try a New Genre"),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}