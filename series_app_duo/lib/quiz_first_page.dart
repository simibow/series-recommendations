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
      appBar: AppBar(title: Text("Recommendation quiz")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Hi, $displayedName! Do you want to watch one of your favorite genres or try something new?"),
          ElevatedButton(
            onPressed: () async {
              await widget.quizAnswers.userChoosesFavoriteGenres();
              // Move to the next question
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizContentPreferencePage(quizAnswers: widget.quizAnswers),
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
                  builder: (context) => QuizNewGenrePage(quizAnswers: widget.quizAnswers),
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